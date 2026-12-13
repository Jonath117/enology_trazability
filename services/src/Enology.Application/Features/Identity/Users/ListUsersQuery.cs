using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Identity.Users;

public sealed record ListUsersQuery : IRequest<IReadOnlyList<UserDto>>;

public sealed class ListUsersQueryHandler(IUsuarioRepository usuarioRepository)
    : IRequestHandler<ListUsersQuery, IReadOnlyList<UserDto>>
{
    public async Task<IReadOnlyList<UserDto>> Handle(
        ListUsersQuery request,
        CancellationToken cancellationToken)
    {
        var usuarios = await usuarioRepository.ListAsync(cancellationToken);
        return usuarios.Select(UserDto.FromEntity).ToList();
    }
}
