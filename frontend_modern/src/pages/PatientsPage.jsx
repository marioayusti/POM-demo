// MODERN FE — patients directory. Everything the legacy ERB did differently:
//   * route is /directory/patients (was /patients)
//   * cards in a grid (was an HTML <table id="patients-table">)
//   * "New Patient" button opens a modal (was a link to a separate /patients/new page)
//   * success feedback is a toast (was a flash banner)
import { useState } from 'react';
import { usePatients } from '../hooks/usePatients';
import { PatientForm } from '../components/PatientForm';
import { Toast } from '../components/Toast';

export function PatientsPage() {
  const { patients, createPatient, toast } = usePatients();
  const [showModal, setShowModal] = useState(false);

  return (
    <main className="directory">
      <header>
        <h1>Patient Directory</h1>
        <button data-testid="new-patient-button" onClick={() => setShowModal(true)}>
          New Patient
        </button>
      </header>

      <section className="card-grid">
        {patients.map((patient) => (
          <article data-testid="patient-card" key={patient.mrn}>
            <h2>{patient.lastName}, {patient.firstName}</h2>
            <span data-testid="patient-mrn">{patient.mrn}</span>
          </article>
        ))}
      </section>

      {showModal && (
        <PatientForm onSubmit={createPatient} onClose={() => setShowModal(false)} />
      )}
      {toast && <Toast testId="toast-success" message="Patient created" />}
    </main>
  );
}
