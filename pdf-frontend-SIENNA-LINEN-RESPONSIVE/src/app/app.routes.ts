import { Routes } from '@angular/router';

import { MainLayout } from './layout/main-layout/main-layout';

import { Dashboard } from './features/dashboard/dashboard';

import { PurchaseEnquiries }
  from './features/purchase-enquiries/purchase-enquiries';

import { WorkEnquiries }
  from './features/work-enquiries/work-enquiries';

import { SupplierResponseComponent }
  from './features/supplier-response/supplier-response';

import { AdminSupplierResponses }
  from './features/admin-supplier-responses/admin-supplier-responses';

import { Login }
  from './features/auth/login/login';

import { Suppliers }
  from './features/suppliers/suppliers';


/* =====================================================
   CHAIRMAN
===================================================== */

import { ChairmanEnquiries }
  from './features/chairman-enquiries/chairman-enquiries';

import { ChairmanEnquiryDetails }
  from './features/chairman-enquiry-details/chairman-enquiry-details';

import { ChairmanSupplierResponse }
  from './features/chairman-supplier-response/chairman-supplier-response';

import { ChairmanMeetings }
  from './features/chairman-meetings/chairman-meetings';

import { ChairmanMeetingDetails }
  from './features/chairman-meeting-details/chairman-meeting-details';
import { ChairmanWorkComparative }
  from './features/chairman-work-comparative/chairman-work-comparative';
import { AdminMeetings }
  from './features/admin-meetings/admin-meetings';
import { SupplierWorkResponse }
  from './features/supplier-work-response/supplier-work-response';


/* =====================================================
   CHAIRMAN COMPARATIVE
===================================================== */

import {
  ChairmanComparativeComponent
} from './features/chairman-comparative/chairman-comparative';

import {
  ChairmanComparativeEnquiries
} from './features/chairman-comparative-enquiries/chairman-comparative-enquiries';


export const routes: Routes = [

  /* =====================================================
     LOGIN
  ====================================================== */

  {
    path: 'login',
    component: Login
  },


  /* =====================================================
     MAIN LAYOUT
  ====================================================== */

  {
    path: '',
    component: MainLayout,

    children: [

      /* -------------------------------------------------
         DEFAULT
      -------------------------------------------------- */

      {
        path: '',
        redirectTo: 'dashboard',
        pathMatch: 'full'
      },


      /* -------------------------------------------------
         DASHBOARD
      -------------------------------------------------- */

      {
        path: 'dashboard',
        component: Dashboard
      },


      /* -------------------------------------------------
         PURCHASE ENQUIRIES
      -------------------------------------------------- */

      {
        path: 'purchase-enquiries',
        component: PurchaseEnquiries
      },


      /* -------------------------------------------------
         WORK ENQUIRIES
      -------------------------------------------------- */

      {
        path: 'work-enquiries',
        component: WorkEnquiries
      },


      /* -------------------------------------------------
         SUPPLIERS
      -------------------------------------------------- */

      {
        path: 'suppliers',
        component: Suppliers
      },


      /* -------------------------------------------------
         SUPPLIER RESPONSE
      -------------------------------------------------- */

      {
        path: 'supplier-response',
        component: SupplierResponseComponent
      },


      /* -------------------------------------------------
         ADMIN SUPPLIER RESPONSES
      -------------------------------------------------- */

      {
        path: 'admin-supplier-responses',
        component: AdminSupplierResponses
      },
      /* -------------------------------------------------
         ADMIN COMMITTEE MEETINGS (create + group PE/WE)
      -------------------------------------------------- */
      {
        path: 'admin-meetings',
        component: AdminMeetings
      },
      /* -------------------------------------------------
         SUPPLIER WORK ENQUIRY RESPONSE
      -------------------------------------------------- */
      {
        path: 'supplier-work-response',
        component: SupplierWorkResponse
      },
      /* -------------------------------------------------
         CHAIRMAN WORK ENQUIRY COMPARATIVE
      -------------------------------------------------- */
      {
        path: 'chairman/work-comparative/:workEnquiryId',
        component: ChairmanWorkComparative
      },


      /* =================================================
         CHAIRMAN
      ================================================= */


      /* -------------------------------------------------
         COMMITTEE MEETINGS
      -------------------------------------------------- */

      {
        path: 'chairman/meetings',
        component: ChairmanMeetings
      },


      /* -------------------------------------------------
         COMMITTEE MEETING DETAILS

         IMPORTANT:
         Generic meetings route comes before
         meetings/:id
      -------------------------------------------------- */

      {
        path: 'chairman/meetings/:id',
        component: ChairmanMeetingDetails
      },


      /* -------------------------------------------------
         CHAIRMAN PURCHASE ENQUIRIES
      -------------------------------------------------- */

      {
        path: 'chairman/enquiries',
        component: ChairmanEnquiries
      },


      /* -------------------------------------------------
         CHAIRMAN SUPPLIER RESPONSE

         IMPORTANT:
         Supplier route comes before
         chairman/enquiries/:id
      -------------------------------------------------- */

      {
        path:
          'chairman/enquiries/:id/supplier/:supplierId',

        component: ChairmanSupplierResponse
      },


      /* -------------------------------------------------
         CHAIRMAN ENQUIRY DETAILS
      -------------------------------------------------- */

      {
        path:
          'chairman/enquiries/:id',

        component: ChairmanEnquiryDetails
      },


      /* =================================================
         CHAIRMAN COMPARATIVE
      ================================================= */


      /* -------------------------------------------------
         COMPARATIVE ENQUIRY SELECTION

         URL:

         /chairman/comparative

         This page displays purchase enquiries
         available for comparison.
      -------------------------------------------------- */

      {
        path:
          'chairman/comparative',

        component:
          ChairmanComparativeEnquiries
      },


      /* -------------------------------------------------
         ACTUAL COMPARATIVE DASHBOARD

         Example:

         /chairman/comparative/1

         1 = enquiryId
      -------------------------------------------------- */

      {
        path:
          'chairman/comparative/:enquiryId',

        component:
          ChairmanComparativeComponent
      }

    ]
  },


  /* =====================================================
     FALLBACK
  ====================================================== */

  {
    path: '**',
    redirectTo: 'login'
  }

];
