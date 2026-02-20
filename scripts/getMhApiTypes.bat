@echo off

:: Generate TypeScript API types from Swagger JSON
npx swagger-typescript-api generate -n ApiTypes.ts -o scripts/ -p https://gitlab.com/Adri-/myhordes/-/raw/arma/assets/js/swagger.json -r

:: Patch the generated file to allow query auth
powershell -Command "(Get-Content scripts\ApiTypes.ts -Raw) -replace 'FullRequestParams\): Promise<HttpResponse<T, E>> => \{', 'FullRequestParams): Promise<HttpResponse<T, E>> => {`n    // Hack to auth using query here`n    query = {`n      ...query,`n      ...this.securityData,`n    };' | Set-Content scripts\ApiTypes.ts -NoNewline"
