import type { Express } from "express";
import { createServer, type Server } from "http";
import { storage } from "./storage";
import express from "express";
import path from "path";

export async function registerRoutes(app: Express): Promise<Server> {
  app.use('/components', express.static(path.join(process.cwd(), 'components')));
  app.use('/libraries', express.static(path.join(process.cwd(), 'libraries')));
  
  app.get('/manifest.json', (req, res) => {
    res.sendFile(path.join(process.cwd(), 'manifest.json'));
  });

  const httpServer = createServer(app);

  return httpServer;
}
