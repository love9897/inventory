<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\StoreOrderRequest;
use App\Http\Resources\OrderResource;
use App\Models\Order;
use App\Services\OrderService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

class OrderController extends Controller
{
    public function __construct(private readonly OrderService $orderService)
    {
    }

    public function store(StoreOrderRequest $request): JsonResponse
    {
        $order = $this->orderService->create($request->validated());

        return OrderResource::make($order)
            ->additional(['message' => 'Order created successfully.'])
            ->response()
            ->setStatusCode(201);
    }

    public function index(Request $request): AnonymousResourceCollection
    {
        return OrderResource::collection(
            $this->ordersForUser($request)
                ->latest()
                ->paginate(15)
        );
    }

    public function show(Request $request, Order $order): OrderResource
    {
        $order = $this->ordersForUser($request)
            ->whereKey($order->id)
            ->firstOrFail();

        return OrderResource::make($order);
    }

    private function ordersForUser(Request $request)
    {
        $user = $request->user();
        $query = Order::query()->with('customer');

        // Admin can see every order and every item.
        if ($user->role === 'admin') {
            return $query->with('items.product');
        }

        // Vendor sees only orders containing their products, and only their items.
        return $query
            ->whereHas('items', function ($itemQuery) use ($user) {
                $itemQuery->where('vendor_id', $user->id);
            })
            ->with([
                'items' => function ($itemQuery) use ($user) {
                    $itemQuery
                        ->where('vendor_id', $user->id)
                        ->with('product');
                },
            ]);
    }
}
