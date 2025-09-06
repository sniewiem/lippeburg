import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Routes, Route } from "react-router-dom";
import Index from "./pages/Index";
import Chronik from "./pages/Chronik";
import Gaestebuch from "./pages/Gaestebuch";
import Tickets from "./pages/Tickets";
import Kontakt from "./pages/Kontakt";
import Test from "./pages/test";
import Impressum from "./pages/Impressum";
import Datenschutz from "./pages/Datenschutz";
import NotFound from "./pages/NotFound";
import Header from "./components/Header";
import Footer from "./components/Footer";
import Backend from "./pages/Backend";


const queryClient = new QueryClient();

const App = () => (
  <QueryClientProvider client={queryClient}>
    {/* <TooltipProvider> */}
      {/* <Toaster /> */}
      {/* <Sonner /> */}
      <BrowserRouter>
        <div className="min-h-screen min-w-screen max-w-screen bg-background flex flex-col">
          <Header />
          <main className="flex-1">
            <Routes>
              <Route path="/" element={<Index />} />
              <Route path="/chronik" element={<Chronik />} />
              <Route path="/gaestebuch" element={<Gaestebuch />} />
              <Route path="/tickets" element={<Tickets />} />
              <Route path="/kontakt" element={<Kontakt />} />
              <Route path="/impressum" element={<Impressum />} />
              <Route path="/datenschutz" element={<Datenschutz />} />
              <Route path="/test" element={<Test />} />
              <Route path="/404" element={<NotFound />} />
              <Route path="/admin_lippeburgtheater" element={<Backend />} />
              <Route path="*" element={<NotFound />} />
            </Routes>
          </main>
          <Footer />
        </div>
      </BrowserRouter>
    {/* </TooltipProvider> */}
  </QueryClientProvider>
);

export default App;
