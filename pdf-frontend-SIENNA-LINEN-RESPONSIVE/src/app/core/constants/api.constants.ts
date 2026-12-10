export const API_CONSTANTS = {
  BASE_URL: 'http://localhost:8075/api/v1',

  AUTH: {
    BASE: '/auth'
  },

  SUPPLIERS: {
    BASE: '/suppliers'
  },

  ENQUIRIES: {
    BASE: '/enquiries'
  },

  WORK_ENQUIRIES: {
    BASE: '/work-enquiries'
  },

  DASHBOARD: {
    BASE: '/dashboard',
    SUMMARY: '/dashboard/summary'
  }
} as const;
