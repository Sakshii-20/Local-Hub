import { render, screen } from '@testing-library/react';
import App from './app';

describe('App', () => {
  it('shows the admin heading', () => {
    render(<App />);

    expect(screen.getByRole('heading', { name: 'Aaspaas Admin' })).toBeTruthy();
  });
});
