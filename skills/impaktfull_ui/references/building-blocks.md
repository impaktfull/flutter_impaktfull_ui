# impaktfull_ui building blocks

A building block is a ready-made screen, or the content of one, composed of impaktfull_ui components. Its name starts with `ImpaktfullUiBB`. Docs: https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks

- **No logic.** A building block shows the screen and reports what the user does through callbacks. The app keeps the state (`email`, `password`, `code`) and does the work (`onLoginTapped` returns a `Future`; the button shows a loading indicator until it completes).
- **Themed by its components**: its inputs follow `theme.components.inputField`, its buttons `theme.components.button`. `ImpaktfullUiBBLicenses` also has `theme.components.bbLicenses`.
- **Translated** with an `ImpaktfullUiBB<Name>Localizations` class, part of `ImpaktfullUiLocalizations` as `bb<Name>` (`bbLogin`, `bbRegister`, ...), or the `localizations` parameter of the widget.
- Login, register, forget password, verify register code and not found are the content of a screen: put them in an `ImpaktfullUiScreen`. `ImpaktfullUiBBLicenses` is a complete screen with its own navigation bar.

`*` = required (the `on...Changed` callbacks are checked with an `assert` and become `required` in 1.0.0).

## Shared layout parameters

Login, register, forget password, verify register code and not found are laid out with `ImpaktfullUiUnifiedScreenLayout`: the form in the center with a width from `theme.components.unifiedScreenLayout`, and optional parts around it.

| Parameter | Type | What |
| --------- | ---- | ---- |
| `topBuilder` | `WidgetBuilder?` | Above the form, e.g. a logo |
| `bottomBuilder` | `WidgetBuilder?` | Below the form |
| `startBuilder` | `Widget? Function(BuildContext)?` | Before the form, e.g. an illustration on a large screen; return `null` to show nothing |
| `endBuilder` | `Widget? Function(BuildContext)?` | After the form; return `null` to show nothing |
| `alignment` | `Alignment` | Where the form is placed vertically (default `Alignment.center`) |

```dart
ImpaktfullUiBBLogin(
  email: _email,
  password: _password,
  onEmailChanged: _onEmailChanged,
  onPasswordChanged: _onPasswordChanged,
  onLoginTapped: _login,
  topBuilder: (context) => Center(
    child: ImpaktfullUiAssetWidget(asset: ImpaktfullUiTheme.of(context).assets.images.logo),
  ),
  endBuilder: (context) {
    if (ImpaktfullUiResponsiveLayout.isMediumOrSmaller(context)) return null;
    return const Expanded(child: LoginIllustration());
  },
)
```

## ImpaktfullUiBBForgetPassword

Asks for an email address to reset a password. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/forget-password)

- `ImpaktfullUiBBForgetPassword(...)`: `email`*, `onEmailChanged`*, `onResetPasswordTapped`* (`Future<void> Function()`), `onBackToLoginTapped` (shows a "Back to login" button), the shared layout parameters, `localizations` (`ImpaktfullUiBBForgetPasswordLocalizations`: `title`, `subtitle`, `emailInputLabel`, `emailInputPlaceholder`, `resetPasswordBtn`, `backToLoginBtn`).

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiBBForgetPassword(
    email: _email,
    onEmailChanged: (value) => setState(() => _email = value),
    onResetPasswordTapped: () => _authRepository.resetPassword(_email),
    onBackToLoginTapped: _goToLogin,
  ),
)
```

## ImpaktfullUiBBLicenses

The license of every package of the app (read from Flutter's `LicenseRegistry`) and custom licenses of the app itself, searchable. A complete screen: do not put it in an `ImpaktfullUiScreen`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/licenses)

- `ImpaktfullUiBBLicenses(...)`: `onBackTapped` (shows a back button), `customLicenses` (`List<ImpaktfullUiLicense>`, shown first, in order), `localizations` (`ImpaktfullUiBBLicensesLocalizations`: `title`, `searchTooltip`, `searchPlaceholder`, `noLicensesFound`).
- `ImpaktfullUiLicense(name:*, licenses:* (markdown texts), image:, imageSemanticLabel:)`.

```dart
ImpaktfullUiBBLicenses(
  onBackTapped: () => Navigator.of(context).pop(),
  customLicenses: const [
    ImpaktfullUiLicense(
      name: 'Photo by Jane Doe',
      licenses: ['Free to use under the [Unsplash license](https://unsplash.com/license).'],
      image: ImpaktfullUiAsset.network('https://example.com/photo.jpg'),
      imageSemanticLabel: 'Mountains at sunrise',
    ),
  ],
)
```

## ImpaktfullUiBBLogin

Log in with an email address and a password. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/login)

- `ImpaktfullUiBBLogin(...)`: `email`*, `password`*, `onEmailChanged`*, `onPasswordChanged`*, `onLoginTapped`* (`Future<void> Function()`), `onRegisterTapped` (shows a "Create new account" button), the shared layout parameters, `localizations` (`ImpaktfullUiBBLoginLocalizations`: `title`, `subtitle`, `emailInputLabel`, `emailInputPlaceholder`, `passwordInputLabel`, `passwordInputPlaceholder`, `loginBtn`, `createNewAccountBtn`).

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiBBLogin(
    email: _email,
    password: _password,
    onEmailChanged: (value) => setState(() => _email = value),
    onPasswordChanged: (value) => setState(() => _password = value),
    onLoginTapped: () => _authRepository.login(_email, _password),
    onRegisterTapped: _goToRegister,
  ),
)
```

## ImpaktfullUiBBNotFound

A page for a route that does not exist, with optional actions. Show it for an unknown route, e.g. from `onGenerateRoute` of `ImpaktfullUiApp`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/not-found)

- `ImpaktfullUiBBNotFound(...)`: `actions` (`List<Widget>`, shown next to each other below the texts), the shared layout parameters, `localizations` (`ImpaktfullUiBBNotFoundLocalizations`: `title`, `subtitle`).

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiBBNotFound(
    actions: [
      ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.primary,
        title: 'Home',
        onTap: _goHome,
      ),
    ],
  ),
)
```

## ImpaktfullUiBBRegister

Create an account with an email address and a password. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/register)

- `ImpaktfullUiBBRegister(...)`: `email`*, `password`*, `onEmailChanged`*, `onPasswordChanged`*, `onRegisterTapped`* (`Future<void> Function()`), `onBackToLoginTapped` (shows a "Back to login" button), the shared layout parameters, `localizations` (`ImpaktfullUiBBRegisterLocalizations`: `title`, `subtitle`, `emailInputLabel`, `emailInputPlaceholder`, `passwordInputLabel`, `passwordInputPlaceholder`, `registerBtn`, `backToLoginBtn`).

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiBBRegister(
    email: _email,
    password: _password,
    onEmailChanged: (value) => setState(() => _email = value),
    onPasswordChanged: (value) => setState(() => _password = value),
    onRegisterTapped: () => _authRepository.register(_email, _password),
    onBackToLoginTapped: _goToLogin,
  ),
)
```

## ImpaktfullUiBBVerifyRegisterCode

Enter the verification code that was sent by email after registering. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks/verify-register-code)

- `ImpaktfullUiBBVerifyRegisterCode(...)`: `code`*, `onCodeChanged`*, `onVerifyCodeTapped`* (`Future<void> Function()`), `onBackTapped` (shows a "Go back" button), the shared layout parameters, `localizations` (`ImpaktfullUiBBVerifyRegisterCodeLocalizations`: `title`, `subtitle`, `codeInputLabel`, `codeInputPlaceholder`, `verifyBtn`, `backBtn`).

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiBBVerifyRegisterCode(
    code: _code,
    onCodeChanged: (value) => setState(() => _code = value),
    onVerifyCodeTapped: () => _authRepository.verify(_code),
    onBackTapped: _goBack,
  ),
)
```

## Translating a building block

```dart
ImpaktfullUiApp(
  title: 'My App',
  localizations: const ImpaktfullUiLocalizations(
    bbLogin: ImpaktfullUiBBLoginLocalizations(
      title: 'Welkom terug!',
      loginBtn: 'Inloggen',
    ),
  ),
  home: const LoginScreen(),
)
```

Or for one widget: `ImpaktfullUiBBLogin(..., localizations: const ImpaktfullUiBBLoginLocalizations(title: 'Welkom terug!'))`.
