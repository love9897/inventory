<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /** Seed the default product categories. */
    public function run(): void
    {
        $categories = [
            'Electronics',
            'Clothing',
            'Groceries',
            'Home & Kitchen',
            'Books',
            'Sports & Fitness',
        ];
        foreach ($categories as $name) {
            Category::firstOrCreate(['name' => $name]);
        }
    }
}
