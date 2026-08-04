<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AuthApiTest extends TestCase
{
    use RefreshDatabase;

    public function test_a_user_can_register_and_receive_a_token(): void
    {
        $response = $this->postJson('/api/register', [
            'name' => 'Vendor User',
            'email' => 'vendor@example.com',
            'password' => 'password123',
            'password_confirmation' => 'password123',
            'device_name' => 'postman',
        ]);

        $response->assertCreated()
            ->assertJsonPath('user.email', 'vendor@example.com')
            ->assertJsonStructure(['message', 'user', 'token']);

        $this->assertDatabaseHas('users', [
            'email' => 'vendor@example.com',
            'role' => 'vendor',
        ]);
    }

    public function test_a_user_can_login_and_receive_a_token(): void
    {
        User::factory()->create([
            'email' => 'vendor@example.com',
            'password' => 'password123',
        ]);

        $this->postJson('/api/login', [
            'email' => 'vendor@example.com',
            'password' => 'password123',
        ])->assertOk()->assertJsonStructure(['message', 'user', 'token']);
    }

    public function test_logout_revokes_the_current_token(): void
    {
        $user = User::factory()->create();
        $token = $user->createToken('postman');

        $this->withToken($token->plainTextToken)
            ->postJson('/api/logout')
            ->assertOk()
            ->assertJsonPath('message', 'Logged out successfully.');

        $this->assertDatabaseMissing('personal_access_tokens', [
            'id' => $token->accessToken->id,
        ]);
    }
}
