<?php

namespace Tests\Feature;

use App\Models\Category;
use App\Models\Customer;
use App\Models\Product;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class OrderAndProductApiTest extends TestCase
{
    use RefreshDatabase;

    public function test_a_successful_order_reduces_stock_correctly(): void
    {
        $vendor = User::factory()->create(['role' => 'vendor']);
        $customer = Customer::create([
            'name' => 'Test Customer',
            'email' => 'customer@example.com',
            'phone' => '9876543210',
        ]);
        $product = $this->createProduct($vendor, ['stock' => 10, 'price' => 250]);

        Sanctum::actingAs($vendor);

        $this->postJson('/api/orders', [
            'customer_id' => $customer->id,
            'items' => [
                ['product_id' => $product->id, 'quantity' => 3],
            ],
        ])->assertCreated()
            ->assertJsonPath('data.total_amount', '750.00')
            ->assertJsonPath('data.items.0.product_id', $product->id)
            ->assertJsonPath('data.items.0.quantity', 3);

        $this->assertDatabaseHas('order_items', [
            'product_id' => $product->id,
            'vendor_id' => $vendor->id,
            'quantity' => 3,
            'price' => 250,
        ]);
        $this->assertDatabaseHas('products', ['id' => $product->id, 'stock' => 7]);
    }

    public function test_an_order_with_insufficient_stock_is_rejected_and_changes_nothing(): void
    {
        $vendor = User::factory()->create(['role' => 'vendor']);
        $customer = Customer::create([
            'name' => 'Test Customer',
            'email' => 'customer@example.com',
            'phone' => '9876543210',
        ]);
        $product = $this->createProduct($vendor, ['stock' => 1]);

        Sanctum::actingAs($vendor);

        $this->postJson('/api/orders', [
            'customer_id' => $customer->id,
            'items' => [
                ['product_id' => $product->id, 'quantity' => 2],
            ],
        ])->assertUnprocessable()
            ->assertJsonValidationErrors('items');

        $this->assertDatabaseCount('orders', 0);
        $this->assertDatabaseCount('order_items', 0);
        $this->assertDatabaseHas('products', ['id' => $product->id, 'stock' => 1]);
    }

    public function test_two_orders_for_the_last_unit_cannot_both_succeed(): void
    {
        $this->markTestSkipped(
            'This requires two simultaneous HTTP requests against a shared MySQL/InnoDB test database. '
            .'SQLite and a single PHPUnit process cannot reproduce row-lock contention.'
        );

        /*
         * Integration test to run with a shared MySQL test database:
         *
         * 1. Create one active product with stock = 1.
         * 2. Start two authenticated POST /api/orders requests at the same time,
         *    each requesting quantity = 1 for that product.
         * 3. Assert exactly one response is 201 and the other is 422.
         * 4. Assert one order item exists and the final stock is 0.
         *
         * The shared InnoDB database is necessary because lockForUpdate() locks
         * database rows; separate SQLite databases cannot share that lock.
         */
    }

    public function test_a_vendor_gets_403_when_updating_another_vendors_product(): void
    {
        $owner = User::factory()->create(['role' => 'vendor']);
        $otherVendor = User::factory()->create(['role' => 'vendor']);
        $product = $this->createProduct($owner);

        Sanctum::actingAs($otherVendor);

        $this->putJson("/api/products/{$product->id}", [
            'name' => 'Attempted change',
        ])->assertForbidden();

        $this->assertDatabaseHas('products', [
            'id' => $product->id,
            'name' => $product->name,
        ]);
    }

    public function test_product_list_filters_sorts_and_paginates_correctly(): void
    {
        $admin = User::factory()->create(['role' => 'admin']);
        $vendor = User::factory()->create(['role' => 'vendor']);
        $category = Category::create(['name' => 'Electronics']);
        $otherCategory = Category::create(['name' => 'Books']);

        foreach (range(1, 16) as $number) {
            Product::create([
                'vendor_id' => $vendor->id,
                'category_id' => $category->id,
                'name' => "Filtered Product {$number}",
                'sku' => "FILTERED-{$number}",
                'price' => 9 + $number,
                'stock' => 10,
                'status' => 'active',
            ]);
        }

        $this->createProduct($vendor, [
            'category_id' => $otherCategory->id,
            'name' => 'Wrong category product',
            'status' => 'active',
        ]);
        $this->createProduct($vendor, [
            'category_id' => $category->id,
            'name' => 'Inactive product',
            'status' => 'inactive',
        ]);

        Sanctum::actingAs($admin);

        $this->getJson('/api/products?category_id='.$category->id
            .'&status=active&min_price=10&max_price=25&sort_by=price&sort_order=desc&page=2')
            ->assertOk()
            ->assertJsonPath('meta.total', 16)
            ->assertJsonCount(1, 'data')
            ->assertJsonPath('data.0.name', 'Filtered Product 1')
            ->assertJsonPath('data.0.price', '10.00');
    }

    private function createProduct(User $vendor, array $overrides = []): Product
    {
        $category = Category::firstOrCreate(['name' => 'Default Category']);

        return Product::create(array_merge([
            'vendor_id' => $vendor->id,
            'category_id' => $category->id,
            'name' => 'Test Product',
            'sku' => 'TEST-'.Str::upper(Str::random(10)),
            'description' => 'Test product description.',
            'price' => 100,
            'stock' => 10,
            'status' => 'active',
        ], $overrides));
    }
}
