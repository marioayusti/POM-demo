// MODERN FE — new-patient modal form (replaces the legacy /patients/new page).
import { useState } from 'react';

export function PatientForm({ onSubmit, onClose }) {
  const [form, setForm] = useState({ firstName: '', lastName: '', mrn: '' });
  const set = (key) => (e) => setForm({ ...form, [key]: e.target.value });

  return (
    <dialog data-testid="patient-form-modal" open>
      <h2>New Patient</h2>

      <input data-testid="first-name-input" placeholder="First name" onChange={set('firstName')} />
      <input data-testid="last-name-input" placeholder="Last name" onChange={set('lastName')} />
      <input data-testid="mrn-input" placeholder="MRN" onChange={set('mrn')} />

      <button data-testid="create-patient-button" onClick={() => onSubmit(form)}>
        Create patient
      </button>
      <button data-testid="cancel-button" onClick={onClose}>Cancel</button>
    </dialog>
  );
}
