<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class ProductSeeder extends Seeder
{
    /** Seed demo products for local development and API testing. */
    public function run(): void
    {
        $this->call(CategorySeeder::class);

        $vendor = User::firstOrCreate(
            ['email' => 'vendor@inventory.com'],
            [
                'name' => 'Demo Vendor',
                'password' => Hash::make('Vendor@12345'),
                'role' => 'vendor',
                'email_verified_at' => now(),
            ],
        );

        $categoryIds = Category::pluck('id', 'name');

        $products = [
            ['name' => 'Wireless Bluetooth Headphones', 'sku' => 'DEMO-HEAD-001', 'category' => 'Electronics', 'price' => 2499.00, 'stock' => 35, 'status' => 'active'],
            ['name' => 'Mechanical Keyboard', 'sku' => 'DEMO-KEYB-002', 'category' => 'Electronics', 'price' => 3299.00, 'stock' => 18, 'status' => 'active'],
            ['name' => 'Cotton Crew Neck T-Shirt', 'sku' => 'DEMO-TSHR-003', 'category' => 'Clothing', 'price' => 599.00, 'stock' => 80, 'status' => 'active'],
            ['name' => 'Slim Fit Denim Jeans', 'sku' => 'DEMO-JEAN-004', 'category' => 'Clothing', 'price' => 1899.00, 'stock' => 42, 'status' => 'active'],
            ['name' => 'Organic Basmati Rice 5kg', 'sku' => 'DEMO-RICE-005', 'category' => 'Groceries', 'price' => 749.00, 'stock' => 60, 'status' => 'active'],
            ['name' => 'Cold Pressed Mustard Oil 1L', 'sku' => 'DEMO-OIL-006', 'category' => 'Groceries', 'price' => 245.00, 'stock' => 55, 'status' => 'active'],
            ['name' => 'Non-Stick Frying Pan', 'sku' => 'DEMO-PAN-007', 'category' => 'Home & Kitchen', 'price' => 1299.00, 'stock' => 26, 'status' => 'active'],
            ['name' => 'Stainless Steel Water Bottle', 'sku' => 'DEMO-BOTT-008', 'category' => 'Home & Kitchen', 'price' => 499.00, 'stock' => 47, 'status' => 'active'],
            ['name' => 'Clean Code', 'sku' => 'DEMO-BOOK-009', 'category' => 'Books', 'price' => 699.00, 'stock' => 15, 'status' => 'active'],
            ['name' => 'Atomic Habits', 'sku' => 'DEMO-BOOK-010', 'category' => 'Books', 'price' => 550.00, 'stock' => 29, 'status' => 'active'],
            ['name' => 'Yoga Mat 6mm', 'sku' => 'DEMO-YOGA-011', 'category' => 'Sports & Fitness', 'price' => 899.00, 'stock' => 33, 'status' => 'active'],
            ['name' => 'Adjustable Dumbbell Set', 'sku' => 'DEMO-DUMB-012', 'category' => 'Sports & Fitness', 'price' => 4499.00, 'stock' => 10, 'status' => 'inactive'],
        ];

        foreach ($products as $item) {
            Product::updateOrCreate(
                ['sku' => $item['sku']],
                [
                    'vendor_id' => $vendor->id,
                    'category_id' => $categoryIds[$item['category']],
                    'name' => $item['name'],
                    'description' => "Demo product: {$item['name']}.",
                    'price' => $item['price'],
                    'stock' => $item['stock'],
                    'status' => $item['status'],
                ],
            );
        }
    }
}
