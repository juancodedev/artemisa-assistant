// src/bot/handlers/scheduling.ts
// Scheduling handler - provides Google Calendar scheduling link when patient explicitly asks to schedule

import { Psicologo } from '../../types';
import { isSchedulingRequest } from '../../utils/validation';

/**
 * Handle scheduling requests.
 * Returns the Google Calendar scheduling link ONLY when explicitly asked.
 * Never offers proactively.
 */
export function handleScheduling(message: string, psicologo: Psicologo): string | null {
  const lowerMsg = message.toLowerCase().trim();

  const wantsToSchedule = isSchedulingRequest(lowerMsg);

  if (wantsToSchedule) {
    return `Puedes revisar los horarios disponibles de ${psicologo.nombre} y reservar tu sesión directamente en su agenda de Google Calendar acá: ${psicologo.link_calcom}`;
  }

  return null;
}

/**
 * Validate that a scheduling request is legitimate (not spam/fake).
 */
export function isValidSchedulingRequest(message: string): boolean {
  // Check for reasonable scheduling indicators
  const hasSchedulingKeyword = message.toLowerCase().includes('agendar');
  const hasTimeReference = /\b(hora|hs|pm|am|tarde|mañana|martes|miércoles|miercoles|jueves|viernes|lunes)\b/i.test(message);
  
  return hasSchedulingKeyword || hasTimeReference;
}
