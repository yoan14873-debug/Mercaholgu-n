import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Mercaholguín | Compra local, fácil y cerca",
  description: "Marketplace local de Holguín, Cuba. Descubre tiendas, productos y servicios."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="es"><body>{children}</body></html>;
}
