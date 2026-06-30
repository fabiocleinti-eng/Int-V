import "@fastify/jwt";

declare module "@fastify/jwt" {
  interface FastifyJWT {
    payload: {
      id: number;
      email: string;
      role: "USER" | "ADMIN";
      nome?: string;
    };
    user: {
      id: number;
      email: string;
      role: "USER" | "ADMIN";
      nome?: string;
    };
  }
}