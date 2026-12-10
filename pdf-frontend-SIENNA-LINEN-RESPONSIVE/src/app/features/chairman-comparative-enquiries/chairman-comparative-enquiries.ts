import {
  Component,
  OnInit,
  inject
} from '@angular/core';

import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';

import {
  ChairmanEnquiry,
  ChairmanEnquiryService
} from '../../core/services/chairman-enquiry';


@Component({
  selector: 'app-chairman-comparative-enquiries',

  standalone: true,

  imports: [
    CommonModule
  ],

  templateUrl:
    './chairman-comparative-enquiries.html',

  styleUrl:
    './chairman-comparative-enquiries.scss'
})
export class ChairmanComparativeEnquiries
  implements OnInit {


  /*
   * --------------------------------------------------
   * Services
   * --------------------------------------------------
   */

  private chairmanEnquiryService =
    inject(ChairmanEnquiryService);

  private router =
    inject(Router);


  /*
   * --------------------------------------------------
   * State
   * --------------------------------------------------
   */

  enquiries: ChairmanEnquiry[] = [];

  loading = false;

  errorMessage = '';


  /*
   * --------------------------------------------------
   * Lifecycle
   * --------------------------------------------------
   */

  ngOnInit(): void {

    this.loadEnquiries();

  }


  /*
   * --------------------------------------------------
   * Load Chairman Enquiries
   * --------------------------------------------------
   */

  loadEnquiries(): void {

    this.loading = true;

    this.errorMessage = '';


    this.chairmanEnquiryService
      .getAllEnquiries()
      .subscribe({

        next: (response) => {

          this.loading = false;


          if (
            response.success &&
            response.data
          ) {

            this.enquiries =
              response.data;

          } else {

            this.enquiries = [];

            this.errorMessage =
              response.message ||
              'Unable to load purchase enquiries.';

          }

        },


        error: (error) => {

          this.loading = false;

          console.error(
            'Comparative Enquiries Error:',
            error
          );


          this.enquiries = [];


          this.errorMessage =
            error?.error?.message ||
            'Unable to load purchase enquiries.';

        }

      });

  }


  /*
   * --------------------------------------------------
   * Open Comparative
   * --------------------------------------------------
   */

  openComparative(
    enquiryId: number
  ): void {

    this.router.navigate([
      '/chairman/comparative',
      enquiryId
    ]);

  }


  /*
   * --------------------------------------------------
   * Back to Chairman Enquiries
   * --------------------------------------------------
   */

  goBack(): void {

    this.router.navigate([
      '/chairman/enquiries'
    ]);

  }


  /*
   * --------------------------------------------------
   * Refresh
   * --------------------------------------------------
   */

  refresh(): void {

    this.loadEnquiries();

  }


  /*
   * --------------------------------------------------
   * Status Class
   * --------------------------------------------------
   */

  getStatusClass(
    status: string
  ): string {

    switch (
      status?.toUpperCase()
    ) {

      case 'SHARED':
        return 'status-shared';

      case 'OPEN':
        return 'status-open';

      case 'CLOSED':
        return 'status-closed';

      case 'COMPLETED':
        return 'status-completed';

      default:
        return 'status-default';

    }

  }


  /*
   * --------------------------------------------------
   * Format Date
   * --------------------------------------------------
   */

  formatDate(
    date: string | null
  ): string {

    if (!date) {

      return '-';

    }


    const parsedDate =
      new Date(date);


    if (
      isNaN(
        parsedDate.getTime()
      )
    ) {

      return '-';

    }


    return parsedDate.toLocaleDateString(
      'en-IN',
      {
        day: '2-digit',
        month: 'short',
        year: 'numeric'
      }
    );

  }

}