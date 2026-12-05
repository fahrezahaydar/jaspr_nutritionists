import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

class ContactFormSection extends StatefulComponent {
  const ContactFormSection({super.key});

  static const _mapSrc =
      'https://maps.google.com/maps?q=-7.7702,110.3775&z=15&output=embed';
  static const _endpoint = String.fromEnvironment(
    'CONTACT_ENDPOINT',
    defaultValue: '',
  );

  @override
  State<ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends State<ContactFormSection> {
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _phone = '';
  String _message = '';
  String? _plan;
  String? _billing;
  Map<String, String> _fieldErrors = {};
  String? _error;
  String? _success;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      final params = Uri.splitQueryString(
        web.window.location.search.startsWith('?')
            ? web.window.location.search.substring(1)
            : web.window.location.search,
      );
      _plan = params['plan'];
      _billing = params['billing'];
      if (_plan != null && _plan!.isNotEmpty) {
        _message =
            'I am interested in the ${_formatPlan(_plan!)} (${_billing ?? 'flexible'} billing). Please contact me with more details.';
      }
    }
  }

  @override
  Component build(BuildContext context) {
    return section(classes: "self-stretch", [
      div(
        classes:
            "mt-30 flex flex-col self-stretch gap-30 rounded-xl border border-green-85 bg-green-95 p-30 l:mt-50 l:flex-row l:gap-40 l:p-60 d:p-80",
        [
          form(
            classes: "flex flex-1 flex-col gap-20",
            attributes: {'novalidate': ''},
            events: {
              'submit': (event) {
                event.preventDefault();
                _submit();
              },
            },
            [
              if (_plan != null && _plan!.isNotEmpty)
                p(
                  classes:
                      "rounded-md border border-green-85 bg-green-90 px-20 py-16 text-start text-[14px] l:text-[16px] font-medium text-gray-20",
                  [
                    Component.text(
                      'Selected plan: ${_formatPlan(_plan!)} (${_billing ?? 'flexible'} billing)',
                    ),
                  ],
                ),
              if (_success != null)
                p(
                  classes:
                      "rounded-md border border-green-70 bg-green-90 px-20 py-16 text-start text-[14px] l:text-[16px] font-medium text-dark-green-20",
                  attributes: {'role': 'status'},
                  [Component.text(_success!)],
                ),
              if (_error != null)
                p(
                  classes:
                      "rounded-md border border-red-300 bg-red-50 px-20 py-16 text-start text-[14px] l:text-[16px] font-medium text-red-700",
                  attributes: {'role': 'alert'},
                  [Component.text(_error!)],
                ),
              div(classes: "flex flex-col gap-20 l:flex-row", [
                _textField(
                  labelText: 'First Name',
                  id: 'first-name',
                  placeholder: 'Enter your First Name',
                  type: InputType.text,
                  value: _firstName,
                  error: _errorFor('firstName'),
                  autocomplete: 'given-name',
                  onChanged: (value) => setState(() {
                    _firstName = value;
                    _fieldErrors.remove('firstName');
                  }),
                ),
                _textField(
                  labelText: 'Last Name',
                  id: 'last-name',
                  placeholder: 'Enter your Last Name',
                  type: InputType.text,
                  value: _lastName,
                  error: _errorFor('lastName'),
                  autocomplete: 'family-name',
                  onChanged: (value) => setState(() {
                    _lastName = value;
                    _fieldErrors.remove('lastName');
                  }),
                ),
              ]),
              _textField(
                labelText: 'Email',
                id: 'email',
                placeholder: 'Enter your Email',
                type: InputType.email,
                value: _email,
                error: _errorFor('email'),
                autocomplete: 'email',
                onChanged: (value) => setState(() {
                  _email = value;
                  _fieldErrors.remove('email');
                }),
              ),
              _textField(
                labelText: 'Phone Number',
                id: 'phone',
                placeholder: 'Enter your Phone Number',
                type: InputType.tel,
                value: _phone,
                error: _errorFor('phone'),
                autocomplete: 'tel',
                onChanged: (value) => setState(() {
                  _phone = value;
                  _fieldErrors.remove('phone');
                }),
              ),
              label(
                htmlFor: 'message',
                classes:
                    "flex flex-col gap-8 text-[16px] font-semibold text-gray-30",
                [
                  Component.text('Message'),
                  textarea(
                    [Component.text(_message)],
                    id: 'message',
                    name: 'message',
                    rows: 4,
                    placeholder: 'Enter your Message',
                    required: true,
                    attributes: {
                      'maxlength': '250',
                      'aria-invalid': (_errorFor('message') != null).toString(),
                      if (_errorFor('message') != null)
                        'aria-describedby': 'message-error',
                    },
                    onInput: (value) => setState(() {
                      _message = value;
                      _fieldErrors.remove('message');
                    }),
                    classes:
                        "w-full rounded-md border border-gray-90 bg-white p-20 text-[16px] text-gray-20 outline-none focus:border-green-70",
                  ),
                  if (_errorFor('message') != null)
                    p(
                      id: 'message-error',
                      classes: "text-start text-[13px] text-red-700",
                      [Component.text(_errorFor('message')!)],
                    ),
                  span(classes: "self-end text-[14px] text-gray-40", [
                    Component.text('Max 250 Chars'),
                  ]),
                ],
              ),
              input(type: InputType.hidden, name: 'plan', value: _plan ?? ''),
              input(
                type: InputType.hidden,
                name: 'billing',
                value: _billing ?? '',
              ),
              button(
                classes:
                    "btn-primary self-stretch ${_submitting ? 'opacity-60 cursor-wait' : ''}",
                type: ButtonType.submit,
                attributes: {if (_submitting) 'disabled': ''},
                [Component.text(_submitting ? 'Sending...' : 'Submit')],
              ),
            ],
          ),
          iframe(
            [],
            src: ContactFormSection._mapSrc,
            classes:
                "min-h-[320px] w-full flex-1 rounded-md border border-green-85 bg-dark-green-15",
            attributes: {'title': 'Our location', 'loading': 'lazy'},
          ),
        ],
      ),
    ]);
  }

  Component _textField({
    required String labelText,
    required String id,
    required String placeholder,
    required InputType type,
    required String value,
    required String? error,
    required String autocomplete,
    required ValueChanged<String> onChanged,
  }) {
    return label(
      htmlFor: id,
      classes:
          "flex flex-1 flex-col gap-8 text-[16px] font-semibold text-gray-30",
      [
        Component.text(labelText),
        input<String>(
          id: id,
          name: id,
          type: type,
          value: value,
          attributes: {
            'placeholder': placeholder,
            'autocomplete': autocomplete,
            'required': '',
            'aria-invalid': (error != null).toString(),
            if (error != null) 'aria-describedby': '$id-error',
          },
          onInput: onChanged,
          classes:
              "w-full rounded-md border ${error != null ? 'border-red-400' : 'border-gray-90'} bg-white p-20 text-[16px] text-gray-20 outline-none focus:border-green-70",
        ),
        if (error != null)
          p(id: '$id-error', classes: "text-start text-[13px] text-red-700", [
            Component.text(error),
          ]),
      ],
    );
  }

  String? _errorFor(String field) => _fieldErrors[field];

  void _submit() async {
    final firstName = _firstName.trim();
    final lastName = _lastName.trim();
    final email = _email.trim();
    final phone = _phone.trim();
    final message = _message.trim();

    final errors = <String, String>{};
    if (firstName.isEmpty) errors['firstName'] = 'First name is required.';
    if (lastName.isEmpty) errors['lastName'] = 'Last name is required.';
    if (email.isEmpty) {
      errors['email'] = 'Email is required.';
    } else if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      errors['email'] = 'Enter a valid email address.';
    }
    if (phone.isEmpty) errors['phone'] = 'Phone number is required.';
    if (message.isEmpty) errors['message'] = 'Message is required.';

    if (errors.isNotEmpty) {
      setState(() {
        _fieldErrors = errors;
        _error = 'Please fix the highlighted fields.';
        _success = null;
      });
      return;
    }

    setState(() {
      _fieldErrors = {};
      _error = null;
      _success = null;
      _submitting = true;
    });

    try {
      if (ContactFormSection._endpoint.isEmpty) {
        _openMailto(
          firstName: firstName,
          lastName: lastName,
          email: email,
          phone: phone,
          message: message,
        );
        setState(() {
          _success =
              'Your email app should open with the message ready to send.';
          _submitting = false;
        });
        return;
      }

      final data = web.FormData();
      data.append('firstName', firstName.toJS);
      data.append('lastName', lastName.toJS);
      data.append('email', email.toJS);
      data.append('phone', phone.toJS);
      data.append('message', message.toJS);
      data.append('_subject', 'Nutritionist contact request'.toJS);
      if (_plan != null) data.append('plan', _plan!.toJS);
      if (_billing != null) data.append('billing', _billing!.toJS);

      final response = await web.window
          .fetch(
            ContactFormSection._endpoint.toJS,
            web.RequestInit(method: 'POST', body: data),
          )
          .toDart;

      if (!response.ok) {
        throw Exception('Request failed with status ${response.status}');
      }

      setState(() {
        _success = 'Thanks! Your message has been sent.';
        _submitting = false;
        _firstName = '';
        _lastName = '';
        _email = '';
        _phone = '';
        _message = '';
        _fieldErrors = {};
      });
    } catch (_) {
      setState(() {
        _error = 'Something went wrong. Please try again or email us directly.';
        _submitting = false;
      });
    }
  }

  void _openMailto({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String message,
  }) {
    final body = [
      'Name: $firstName $lastName',
      'Email: $email',
      'Phone: $phone',
      if (_plan != null) 'Plan: ${_formatPlan(_plan!)}',
      if (_billing != null) 'Billing: $_billing',
      '',
      message,
    ].join('\n');

    final uri = Uri(
      scheme: 'mailto',
      path: 'hello@squareup.com',
      queryParameters: {
        'subject': 'Nutritionist contact request',
        'body': body,
      },
    );
    web.window.location.href = uri.toString();
  }

  String _formatPlan(String plan) {
    return plan
        .split('-')
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }
}
