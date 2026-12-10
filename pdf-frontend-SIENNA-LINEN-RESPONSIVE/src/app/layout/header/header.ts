import { Component, HostListener, inject } from '@angular/core';
import { Router } from '@angular/router';
import { Auth } from '../../core/services/auth';

@Component({
  selector: 'app-header',
  standalone: true,
  imports: [],
  templateUrl: './header.html',
  styleUrl: './header.scss'
})
export class Header {
  private readonly auth = inject(Auth);
  private readonly router = inject(Router);

  profileOpen = false;

  /** Signed-in user, read once when the layout is created (after login). */
  private readonly currentUser = this.auth.getUser();

  readonly userName: string =
    (this.currentUser?.fullName || this.currentUser?.username || 'User').trim();

  readonly userInitials: string = this.buildInitials(this.userName);

  readonly userRole: string = this.buildRoleLabel(this.currentUser?.role);

  toggleSidebar(): void {
    window.dispatchEvent(new CustomEvent('pdf-toggle-sidebar'));
  }

  toggleProfileMenu(): void {
    this.profileOpen = !this.profileOpen;
  }

  logout(): void {
    this.profileOpen = false;
    this.auth.logout();
    this.router.navigate(['/login']);
  }

  @HostListener('document:click')
  closeProfileMenu(): void {
    this.profileOpen = false;
  }

  @HostListener('document:keydown.escape')
  closeProfileMenuOnEscape(): void {
    this.profileOpen = false;
  }

  private buildInitials(name: string): string {
    const parts = name.split(/\s+/).filter(Boolean);

    if (parts.length === 0) {
      return 'U';
    }

    if (parts.length === 1) {
      return parts[0].charAt(0).toUpperCase();
    }

    return (
      parts[0].charAt(0) + parts[parts.length - 1].charAt(0)
    ).toUpperCase();
  }

  private buildRoleLabel(role?: string): string {
    switch (String(role || '').trim().toUpperCase()) {
      case 'SUPPLIER':
        return 'Supplier';

      case 'PURCHASE_COMMITTEE_CHAIRMAN':
      case 'CHAIRMAN':
        return 'Committee Chairman';

      case 'PURCHASE_ADMIN':
      case 'ADMIN':
        return 'Purchase Department';

      default:
        return 'Purchase Management';
    }
  }
}
