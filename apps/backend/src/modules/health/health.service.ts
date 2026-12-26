import { Injectable } from '@nestjs/common';
import type { HealthResponse } from '@aaspaas/shared-types';

@Injectable()
export class HealthService {
  check(): HealthResponse {
    return { status: 'ok' };
  }
}
