<?php

namespace Database\Seeders;

use App\Models\Customer;
use Illuminate\Database\Seeder;

class CustomerSeeder extends Seeder
{
    public function run(): void
    {
        $customers = [
            [
                'name' => 'Rahul Sharma',
                'email' => 'rahul@example.com',
                'phone' => '9876543210',
            ],
            [
                'name' => 'Priya Verma',
                'email' => 'priya@example.com',
                'phone' => '9876543211',
            ],
            [
                'name' => 'Aman Khan',
                'email' => 'aman@example.com',
                'phone' => '9876543212',
            ],
        ];

        foreach ($customers as $customer) {
            Customer::updateOrCreate(
                ['email' => $customer['email']],
                $customer,
            );
        }
    }
}
