// @ts-check
/** @type {import('next').InstrumentationHook} */
export const register = async () => {
  if (process.env.NODE_ENV === 'production' && process.env.SENTRY_DSN) {
    try {
      const { register: registerSentry } = await import('@sentry/nextjs');
      await registerSentry({
        dsn: process.env.SENTRY_DSN,
        tracesSampleRate: 0.1,
        environment: process.env.NODE_ENV,
        release: my-pro-project@${process.env.npm_package_version},
      });
      console.log('Sentry instrumentation registered successfully.');
    } catch (err) {
      console.error('Sentry registration failed:', err);
    }
  }
};