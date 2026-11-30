/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        background: "#F8F9FA",
        surface: "#FFFFFF",
        border: "#E2E8F0",
        navy: {
          DEFAULT: "#0F2942",
          50: "#F0F4F8",
          100: "#D9E2EC",
          200: "#BCCCDC",
          700: "#1A365D",
          800: "#0F2942",
          900: "#0A1926",
        },
        pine: {
          DEFAULT: "#14532D",
          50: "#F0FDF4",
          100: "#DCFCE7",
          600: "#166534",
          700: "#14532D",
          800: "#114224",
        },
        slate: {
          muted: "#64748B",
          dark: "#1E293B",
          light: "#F1F5F9",
        }
      },
      fontFamily: {
        serif: ["Newsreader", "Lora", "Georgia", "serif"],
        sans: ["Inter", "-apple-system", "BlinkMacSystemFont", "Segoe UI", "sans-serif"],
        mono: ["JetBrains Mono", "Menlo", "monospace"],
      },
      boxShadow: {
        subtle: "0 1px 3px 0 rgba(0, 0, 0, 0.04), 0 1px 2px 0 rgba(0, 0, 0, 0.02)",
      }
    },
  },
  plugins: [],
};
