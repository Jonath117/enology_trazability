FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY Directory.Build.props .
COPY Directory.Packages.props .
COPY api/Enology.Api.csproj api/
COPY src/Enology.Domain/Enology.Domain.csproj src/Enology.Domain/
COPY src/Enology.Application/Enology.Application.csproj src/Enology.Application/
COPY src/Enology.Infrastructure/Enology.Infrastructure.csproj src/Enology.Infrastructure/

RUN dotnet restore api/Enology.Api.csproj

COPY api/ api/
COPY src/ src/

RUN dotnet publish api/Enology.Api.csproj -c Release -o /app/publish --no-restore /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

EXPOSE 8080
ENV ASPNETCORE_URLS=http://+:8080

COPY --from=build /app/publish .
USER $APP_UID

ENTRYPOINT ["dotnet", "Enology.Api.dll"]
