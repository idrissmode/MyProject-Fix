import type { Config } from 'tailwindcss';
import forms from '@tailwindcss/forms';
import typography from '@tailwindcss/typography';
import aspectRatio from '@tailwindcss/aspect-ratio';

const config: Config = {
  content: [
    './src/app//*.{js,ts,jsx,tsx,mdx}',
    './src/components//*.{js,ts,jsx,tsx,mdx}',
    './src/lib//*.{js,ts,jsx,tsx,mdx}',
    './src/providers//*.{js,ts,jsx,tsx,mdx}',
  ],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        primary: {
          50: '#f0f9ff',
          100: '#e0f2fe',
          500: '#0ea5e9',
          600: '#0284c7',
          700: '#0369a1',
        },
        dark: {
          800: '#1e293b',
          900: '#0f172a',
        },
      },
      fontFamily: {
        sans: ['var(--font-inter)', 'sans-serif'],
        mono: ['var(--font-roboto-mono)', 'monospace'],
      },
      keyframes: {
        'fade-in': {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
      },
      animation: {
        'fade-in': 'fade-in 0.3s ease-out',
      },
    },
  },
  plugins: [
    forms({ strategy: 'class' }),
    typography,
    aspectRatio,
  ],
  safelist: [
    {
      pattern: /bg-(red|green|blue|yellow|purple|pink|indigo|primary)-(100|200|300|400|500)/,
      variants: ['hover', 'focus', 'dark'],
    },
    {
      pattern: /text-(red|green|blue|yellow|purple|pink|indigo|primary)-(600|700|800|900)/,
      variants: ['hover', 'focus', 'dark'],
    },
  ]
};

export default config;