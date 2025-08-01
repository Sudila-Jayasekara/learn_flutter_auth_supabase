# Email Confirmation Setup with Supabase and Flutter

This guide explains how to set up email confirmation using OTP (One-Time Password) tokens with Supabase and Flutter, following the best practices discussed in the community.

## Why Use OTP Instead of Email Links?

As mentioned in the Supabase community discussion, OTP tokens provide several advantages:

1. **Better control**: Everything is handled within your app
2. **Reliability**: No issues with email links being pre-scanned by security tools (like Microsoft Outlook)
3. **User experience**: Users don't leave your app to verify their email
4. **Security**: Less prone to link expiration issues

## Current Implementation

Your app now includes a complete OTP-based email verification system:

### 1. Sign Up Flow
- User enters first name, last name, email, and password
- App calls `supabase.auth.signUp()` with user data
- Supabase sends an OTP to the user's email
- User is redirected to OTP verification page

### 2. OTP Verification Flow
- User enters the 6-digit OTP from their email
- App calls `supabase.auth.verifyOTP()` with the token
- On success, user is signed in and redirected

### 3. Resend OTP
- User can request a new OTP if they didn't receive the first one
- App calls `supabase.auth.resend()` to send a new token

## Supabase Email Template Configuration

To use OTP tokens in your email templates:

1. Go to your Supabase Dashboard
2. Navigate to Authentication > Email Templates
3. Edit the "Confirm signup" template
4. Use `{{ .Token }}` instead of `{{ .ConfirmationURL }}` in your template

### Example Email Template

```html
<h2>Welcome to [Your App Name]!</h2>
<p>Thank you for signing up. Please use the following verification code to confirm your email address:</p>

<div style="font-size: 32px; font-weight: bold; text-align: center; background: #f4f4f4; padding: 20px; margin: 20px 0; border-radius: 8px;">
  {{ .Token }}
</div>

<p>This code will expire in 60 minutes for security reasons.</p>
<p>If you didn't request this, please ignore this email.</p>
```

## Code Structure

The implementation follows clean architecture principles:

```
lib/features/auth/
├── data/
│   ├── datasources/auth_remote_data_source.dart  # Supabase API calls
│   └── repositories/auth_repository_impl.dart    # Repository implementation
├── domain/
│   ├── entities/user.dart                        # User entity
│   ├── repository/auth_repository.dart           # Repository interface
│   └── usecases/                                # Use cases
│       ├── user_sign_up.dart
│       ├── verify_otp.dart
│       └── resend_otp.dart
└── presentation/
    ├── bloc/auth_bloc.dart                       # State management
    └── pages/
        ├── signup_page.dart
        ├── signin_page.dart
        └── otp_verification_page.dart
```

## Testing the Flow

1. **Sign Up**: Create a new account with a valid email
2. **Check Email**: Look for the OTP code in your email inbox
3. **Verify**: Enter the 6-digit code in the verification page
4. **Resend**: Test the resend functionality if needed

## Security Notes

- OTP tokens expire automatically (default: 60 minutes)
- Each token can only be used once
- Rate limiting is applied to prevent abuse
- Email verification is required before users can sign in

## Troubleshooting

### Common Issues

1. **OTP not received**: Check spam folder, verify email address
2. **OTP expired**: Request a new code using the resend button
3. **Invalid OTP**: Ensure you're entering the correct 6-digit code

### Email Template Issues

If you're still using the default email template with links instead of OTP:
1. Go to Supabase Dashboard > Authentication > Email Templates
2. Replace `{{ .ConfirmationURL }}` with `{{ .Token }}`
3. Update the template text to mention the code instead of clicking a link

## Next Steps

You can enhance this implementation by:

1. Adding password reset functionality using OTP
2. Implementing email change verification
3. Adding phone number verification
4. Customizing the email templates further
5. Adding analytics to track verification rates

Your email confirmation system is now complete and follows industry best practices!
