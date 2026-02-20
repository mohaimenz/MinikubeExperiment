import { useState, useEffect } from 'react';
import './App.css';

// Use environment variable or default to localhost
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

function App() {
  const [users, setUsers] = useState([]);
  const [firstName, setFirstName] = useState('');
  const [lastName, setLastName] = useState('');
  const [selectedUserId, setSelectedUserId] = useState(null);
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  // Fetch all users on component mount
  useEffect(() => {
    fetchUsers();
  }, []);

  // Fetch all users from API
  const fetchUsers = async () => {
    try {
      setLoading(true);
      setError('');
      const response = await fetch(`${API_BASE_URL}/api/users`);
      if (!response.ok) {
        throw new Error('Failed to fetch users');
      }
      const data = await response.json();
      setUsers(data);
    } catch (err) {
      setError('Error loading users: ' + err.message);
      console.error('Error fetching users:', err);
    } finally {
      setLoading(false);
    }
  };

  // Handle form submission (create or update)
  const handleSave = async (e) => {
    e.preventDefault();
    setError('');

    // Validate inputs
    const trimmedFirstName = firstName.trim();
    const trimmedLastName = lastName.trim();

    if (!trimmedFirstName || !trimmedLastName) {
      setError('First name and last name are required');
      return;
    }

    if (trimmedFirstName.length > 50 || trimmedLastName.length > 50) {
      setError('First name and last name must be 50 characters or less');
      return;
    }

    try {
      setLoading(true);

      if (selectedUserId) {
        // Update existing user
        const response = await fetch(`${API_BASE_URL}/api/users/${selectedUserId}`, {
          method: 'PUT',
          headers: {
            'Content-Type': 'application/json',
          },
          body: JSON.stringify({
            firstName: trimmedFirstName,
            lastName: trimmedLastName,
          }),
        });

        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.detail || 'Failed to update user');
        }
      } else {
        // Create new user
        const response = await fetch(`${API_BASE_URL}/api/users`, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          body: JSON.stringify({
            firstName: trimmedFirstName,
            lastName: trimmedLastName,
          }),
        });

        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.detail || 'Failed to create user');
        }
      }

      // Reload grid and clear form
      await fetchUsers();
      clearForm();
    } catch (err) {
      setError(err.message);
      console.error('Error saving user:', err);
    } finally {
      setLoading(false);
    }
  };

  // Handle row selection
  const handleRowClick = (user) => {
    setSelectedUserId(user.id);
    setFirstName(user.firstName);
    setLastName(user.lastName);
    setError('');
  };

  // Handle delete
  const handleDelete = async (userId, e) => {
    e.stopPropagation(); // Prevent row selection

    if (!window.confirm('Are you sure you want to delete this user?')) {
      return;
    }

    try {
      setLoading(true);
      setError('');

      const response = await fetch(`${API_BASE_URL}/api/users/${userId}`, {
        method: 'DELETE',
      });

      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.detail || 'Failed to delete user');
      }

      // Reload grid
      await fetchUsers();

      // Clear form if the deleted user was selected
      if (selectedUserId === userId) {
        clearForm();
      }
    } catch (err) {
      setError(err.message);
      console.error('Error deleting user:', err);
    } finally {
      setLoading(false);
    }
  };

  // Clear form and selection
  const clearForm = () => {
    setFirstName('');
    setLastName('');
    setSelectedUserId(null);
    setError('');
  };

  return (
    <div className="App">
      <div className="container">
        <h1>User Management</h1>

        {error && (
          <div className="error-message">
            {error}
          </div>
        )}

        {/* Form Section */}
        <div className="form-section">
          <h2>{selectedUserId ? 'Update User' : 'Add New User'}</h2>
          <form onSubmit={handleSave}>
            <div className="form-group">
              <label htmlFor="firstName">First Name:</label>
              <input
                type="text"
                id="firstName"
                value={firstName}
                onChange={(e) => setFirstName(e.target.value)}
                placeholder="Enter first name"
                maxLength={50}
                disabled={loading}
              />
            </div>

            <div className="form-group">
              <label htmlFor="lastName">Last Name:</label>
              <input
                type="text"
                id="lastName"
                value={lastName}
                onChange={(e) => setLastName(e.target.value)}
                placeholder="Enter last name"
                maxLength={50}
                disabled={loading}
              />
            </div>

            <div className="button-group">
              <button type="submit" className="btn btn-primary" disabled={loading}>
                {loading ? 'Saving...' : 'Save'}
              </button>
              {selectedUserId && (
                <button
                  type="button"
                  className="btn btn-secondary"
                  onClick={clearForm}
                  disabled={loading}
                >
                  Cancel
                </button>
              )}
            </div>
          </form>
        </div>

        {/* Table Section */}
        <div className="table-section">
          <h2>Users List</h2>
          {loading && users.length === 0 ? (
            <p>Loading users...</p>
          ) : users.length === 0 ? (
            <p>No users found. Add your first user above!</p>
          ) : (
            <table className="users-table">
              <thead>
                <tr>
                  <th>First Name</th>
                  <th>Last Name</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                {users.map((user) => (
                  <tr
                    key={user.id}
                    onClick={() => handleRowClick(user)}
                    className={selectedUserId === user.id ? 'selected' : ''}
                  >
                    <td>{user.firstName}</td>
                    <td>{user.lastName}</td>
                    <td>
                      <button
                        className="btn-delete"
                        onClick={(e) => handleDelete(user.id, e)}
                        disabled={loading}
                        title="Delete user"
                      >
                        ❌
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          )}
        </div>
      </div>
    </div>
  );
}

export default App;
