import {
  HttpInterceptorFn
} from '@angular/common/http';

import {
  inject
} from '@angular/core';

import {
  Router
} from '@angular/router';

import {
  catchError,
  throwError
} from 'rxjs';

import {
  Auth
} from '../services/auth';


export const authInterceptor: HttpInterceptorFn = (req, next) => {

  const auth = inject(Auth);
  const router = inject(Router);

  const token = auth.getToken();

  /*
   * No token available.
   * Send request normally.
   */
  if (!token) {
    return next(req);
  }

  /*
   * Attach JWT token.
   */
  const authReq = req.clone({
    setHeaders: {
      Authorization: `Bearer ${token}`
    }
  });

  /*
   * Handle authentication errors.
   */
  return next(authReq).pipe(

    catchError((error) => {

      /*
       * 401 = Unauthorized
       *
       * This can happen when:
       * - JWT is expired
       * - JWT is invalid
       * - JWT is no longer accepted
       */
      if (error.status === 401) {

        console.warn(
          'Authentication failed. Redirecting to login.'
        );

        /*
         * Remove expired token and user.
         */
        auth.logout();

        /*
         * Go to login page.
         */
        router.navigate(['/login']);
      }

      return throwError(() => error);
    })

  );
};