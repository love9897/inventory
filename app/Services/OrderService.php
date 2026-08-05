<?php

namespace App\Services;

use App\Models\Order;
use App\Models\Product;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class OrderService
{
    public function __construct(private readonly ProductListService $productListService)
    {
    }

    public function create(array $data): Order
    {
        $order = DB::transaction(function () use ($data): Order {
            $productIds = array_column($data['items'], 'product_id');
            sort($productIds);

            $products = Product::query()
                ->whereIn('id', $productIds)
                ->orderBy('id')
                ->lockForUpdate()
                ->get()
                ->keyBy('id');

            $totalAmount = 0;
            $orderItems = [];

            // First validate every item. Stock is not reduced in this loop.
            foreach ($data['items'] as $item) {
                $product = $products->get($item['product_id']);
                $quantity = $item['quantity'];

                if (! $product || $product->status !== 'active') {
                    throw ValidationException::withMessages([
                        'items' => ['One or more products are unavailable.'],
                    ]);
                }

                if ($product->stock < $quantity) {
                    throw ValidationException::withMessages([
                        'items' => ["Insufficient stock for {$product->name}."],
                    ]);
                }

                $totalAmount += $product->price * $quantity;

                $orderItems[] = [
                    'product_id' => $product->id,
                    'vendor_id' => $product->vendor_id,
                    'quantity' => $quantity,
                    'price' => $product->price,
                ];
            }

            $order = Order::create([
                'customer_id' => $data['customer_id'],
                'total_amount' => round($totalAmount, 2),
            ]);

            $order->items()->createMany($orderItems);

            foreach ($orderItems as $item) {
                $products->get($item['product_id'])->decrement('stock', $item['quantity']);
            }

            return $order->load(['customer', 'items.product']);
        });

        $this->productListService->clearCache();

        return $order;
    }
}
