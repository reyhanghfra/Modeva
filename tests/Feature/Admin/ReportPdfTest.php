<?php

namespace Tests\Feature\Admin;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ReportPdfTest extends TestCase
{
    use RefreshDatabase;

    public function test_admin_can_download_pdf_report_for_a_period(): void
    {
        $admin = User::factory()->create(['role' => 'admin', 'is_active' => true]);

        $response = $this->actingAs($admin)->get(route('admin.reports.pdf', [
            'start_date' => now()->startOfMonth()->toDateString(),
            'end_date' => now()->toDateString(),
        ]));

        $response->assertOk();
        $this->assertStringContainsString('application/pdf', $response->headers->get('Content-Type'));
        $this->assertStringContainsString('.pdf', $response->headers->get('Content-Disposition'));
    }

    public function test_petugas_cannot_download_pdf_report(): void
    {
        $petugas = User::factory()->create(['role' => 'petugas', 'is_active' => true]);

        $this->actingAs($petugas)->get(route('admin.reports.pdf'))->assertForbidden();
    }

    public function test_pelanggan_cannot_download_pdf_report(): void
    {
        $pelanggan = User::factory()->create(['role' => 'pelanggan', 'is_active' => true]);

        $this->actingAs($pelanggan)->get(route('admin.reports.pdf'))->assertForbidden();
    }

    public function test_guest_is_redirected_to_login_from_pdf_report(): void
    {
        $this->get(route('admin.reports.pdf'))->assertRedirect(route('login'));
    }
}