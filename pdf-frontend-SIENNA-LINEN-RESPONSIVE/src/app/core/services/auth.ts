
import { Injectable, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, tap } from 'rxjs';

import { API_CONSTANTS } from '../constants/api.constants';

export interface LoginRequest {
  username: string;
  password: string;
}

export interface AuthUser {
  userId: number;
  username: string;
  role: string;
  supplierId: number | null;
  fullName: string;
  email: string;
}

export interface LoginResponse {
  success: boolean;
  message: string;
  data?: {
    token: string;
    user: AuthUser;
  };
}

@Injectable({
  providedIn: 'root'
})
export class Auth {
  private readonly http = inject(HttpClient);

  private readonly TOKEN_KEY = 'pdf_project_token';
  private readonly USER_KEY = 'pdf_project_user';

  login(credentials: LoginRequest): Observable<LoginResponse> {
    return this.http
      .post<LoginResponse>(
        `${API_CONSTANTS.BASE_URL}${API_CONSTANTS.AUTH.BASE}/login`,
        credentials
      )
      .pipe(
        tap((response) => {
          if (response.success && response.data?.token) {
            localStorage.setItem(
              this.TOKEN_KEY,
              response.data.token
            );

            if (response.data.user) {
              localStorage.setItem(
                this.USER_KEY,
                JSON.stringify(response.data.user)
              );
            }
          }
        })
      );
  }

  getToken(): string | null {
    return localStorage.getItem(this.TOKEN_KEY);
  }

  getUser(): AuthUser | null {
    const user = localStorage.getItem(this.USER_KEY);

    if (!user) {
      return null;
    }

    try {
      return JSON.parse(user) as AuthUser;
    } catch {
      return null;
    }
  }

  isLoggedIn(): boolean {
    return !!this.getToken();
  }

  logout(): void {
    localStorage.removeItem(this.TOKEN_KEY);
    localStorage.removeItem(this.USER_KEY);
  }
}
