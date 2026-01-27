json.extract! user, :id, :fname, :lname, :password_digest, :status, :email, :isadmin, :created_at, :updated_at
json.url user_url(user, format: :json)
