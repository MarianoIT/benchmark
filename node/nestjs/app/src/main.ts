import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule, {
    logger: false, // Disable all logging
  });
  
  await app.listen(5515, '0.0.0.0');
  // Startup message removed for production-like setup
}

bootstrap();