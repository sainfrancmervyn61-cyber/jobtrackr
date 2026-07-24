import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "ChromaStyle | Maison de Numérisation Colorimétrique",
  description: "L'art de révéler votre harmonie unique par l'intelligence artificielle.",
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="fr" className="dark">
      <body className="min-h-screen bg-[#050814] text-[#F8F5EE] antialiased selection:bg-[#D4AF37] selection:text-[#050814]">
        {children}
      </body>
    </html>
  );
}