<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            // SKU, vendor_id, and category_id are already indexed by their existing constraints.
            $table->index('status', 'products_status_index');
            $table->index('price', 'products_price_index');
            $table->index('name', 'products_name_index');
            $table->index('stock', 'products_stock_index');
            $table->index('created_at', 'products_created_at_index');
            $table->index(['vendor_id', 'status'], 'products_vendor_status_index');
        });

        Schema::table('order_items', function (Blueprint $table) {
            $table->index(['vendor_id', 'order_id'], 'order_items_vendor_order_index');
        });
    }

    public function down(): void
    {
        Schema::table('order_items', function (Blueprint $table) {
            $table->dropIndex('order_items_vendor_order_index');
        });

        Schema::table('products', function (Blueprint $table) {
            $table->dropIndex('products_status_index');
            $table->dropIndex('products_price_index');
            $table->dropIndex('products_name_index');
            $table->dropIndex('products_stock_index');
            $table->dropIndex('products_created_at_index');
            $table->dropIndex('products_vendor_status_index');
        });
    }
};
