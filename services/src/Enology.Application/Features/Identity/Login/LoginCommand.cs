using MediatR;

namespace Enology.Application.Features.Identity.Login;

public sealed record LoginCommand(string Correo, string Password) : IRequest<LoginResponse>;
