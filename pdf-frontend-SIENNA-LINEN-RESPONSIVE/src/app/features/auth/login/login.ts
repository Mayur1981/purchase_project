 import { Component, inject } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';

import {
  Auth,
  LoginRequest
} from '../../../core/services/auth';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [FormsModule],
  templateUrl: './login.html',
  styleUrl: './login.scss'
})
export class Login {
  private readonly auth = inject(Auth);
  private readonly router = inject(Router);

  credentials: LoginRequest = {
    username: '',
    password: ''
  };

  showPassword = false;
  loading = false;
  errorMessage = '';

  onSubmit(): void {
    this.errorMessage = '';

    const username = this.credentials.username.trim();
    const password = this.credentials.password;

    if (!username || !password) {
      this.errorMessage =
        'Please enter username and password.';
      return;
    }

    this.loading = true;

    this.auth.login({
      username,
      password
    }).subscribe({
      next: (response) => {
        this.loading = false;

        if (response.success && response.data?.token) {

          const role = response.data.user?.role;

          // Supplier
          if (role === 'SUPPLIER') {
            this.router.navigate(['/supplier-response']);
            return;
          }

          // Purchase Committee Chairman
          if (role === 'PURCHASE_COMMITTEE_CHAIRMAN') {
            this.router.navigate(['/dashboard']);
            return;
          }

          // Purchase Admin
          if (role === 'PURCHASE_ADMIN') {
            this.router.navigate(['/dashboard']);
            return;
          }

          // Fallback
          this.router.navigate(['/dashboard']);
          return;
        }

        this.errorMessage =
          response.message ||
          'Login failed. Please check your credentials.';
      },

      error: (error) => {
        this.loading = false;

        console.error(
          'Login API error:',
          error
        );

        this.errorMessage =
          error?.error?.message ||
          'Unable to login. Please check your username and password.';
      }
    });
  }

  togglePassword(): void {
    this.showPassword = !this.showPassword;
  }
}