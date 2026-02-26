{
  lib,
  python3,
  fetchFromGitHub,
  # natto,
  # mecab,

  pkgs,
  ...
}:
let
  python = pkgs.python312;
  pythonPackages = python.pkgs;

  platformdirs-pinned =
    let
      pname = "platformdirs";
      version = "3.11.0";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-z47lKjr9uWUHLcxlJDPgx+PkDPXqFHfNSzsdLrdUlbM=";
      };
      nativeBuildInputs = with pythonPackages; [
        hatchling
        hatch-vcs
      ];
      meta = with pkgs.lib; {
        description = "A small library for determining appropriate platform-specific dirs";
        homepage = "https://github.com/platformdirs/platformdirs";
        license = licenses.mit;
      };
    };

  waitress-pinned =
    let
      pname = "waitress";
      version = "2.1.2";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-eApAgsX7wP3movz+Xibm78Ho9CVzCGPAQIV2l4H1Hro=";
      };
      nativeBuildInputs = with pythonPackages; [
        setuptools
      ];
      meta = with pkgs.lib; {
        description = "A production-quality pure-Python WSGI server";
        homepage = "https://github.com/Pylons/waitress";
        license = licenses.mit;
      };
    };

  chardet-pkg =
    let
      pname = "chardet";
      version = "5.2.0";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-Gztv9HmoxBS8P6LAhSmVaVxKAm3NbQYzst0JLKOcHPc=";
      };
      nativeBuildInputs = with pythonPackages; [
        setuptools
      ];
      meta = with pkgs.lib; {
        description = "Universal character encoding detector for Python";
        homepage = "https://github.com/chardet/chardet";
        license = licenses.lgpl21Only;
      };
    };

  subtitle-parser-pkg =
    let
      pname = "subtitle_parser";
      version = "2.0.1";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-EhWQdYbG/72979WcDuTzUCam2tbPh5CPP0pwsbtZ41M=";
      };
      nativeBuildInputs = with pythonPackages; [
        poetry-core
      ];
      propagatedBuildInputs = with pythonPackages; [
        chardet-pkg
        future
      ];
      meta = with pkgs.lib; {
        description = "A Python library for parsing subtitle files";
        homepage = "https://github.com/emre/subtitle-parser";
        license = licenses.mit;
      };
    };

  # need an older version than the one in nixpkgs
  xmltodict = pythonPackages.buildPythonPackage rec {
    pname = "xmltodict";
    version = "0.14.2";
    pyproject = true;

    src = pkgs.fetchPypi {
      inherit pname version;
      hash = "sha256-IB58KLshDjdJmdHd5jgpI6sO0ail+u7OSKtSW3gQpVM=";
    };

    build-system = with pythonPackages; [ setuptools ];

    nativeCheckInputs = with pythonPackages; [ pytestCheckHook ];

    pythonImportsCheck = [ "xmltodict" ];

    meta = with lib; {
      description = "Makes working with XML feel like you are working with JSON";
      homepage = "https://github.com/martinblech/xmltodict";
      changelog = "https://github.com/martinblech/xmltodict/blob/v${version}/CHANGELOG.md";
      license = licenses.mit;
      maintainers = [ ];
    };
  };

  openepub-pkg =
    let
      pname = "openepub";
      version = "0.0.9";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-qki9VVUn/zMXIkzQ+Zu5D3CXGpBbO97xRVfttYMrR9s=";
      };
      nativeBuildInputs = with pythonPackages; [
        hatchling
      ];
      propagatedBuildInputs = with pythonPackages; [
        beautifulsoup4
        xmltodict
      ];
      meta = with pkgs.lib; {
        description = "A simple epub parser";
        homepage = "https://github.com/gaohongnan/openepub";
        license = licenses.mit;
      };
    };

  natto-py-pkg =
    let
      pname = "natto-py";
      version = "1.0.1";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "setuptools";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-dgEDuzlyMu4DPJkk0TV+MrFCu+Ey/GpDuM+C3WtlToY=";
      };
      nativeBuildInputs = [ pkgs.mecab ];
      propagatedBuildInputs = with pythonPackages; [ cffi ];

      meta = with pkgs.lib; {
        description = "A Python wrapper for MeCab";
        homepage = "https://github.com/buruzaemon/natto-py";
        license = licenses.bsd3;
      };
    };

  jaconv-pkg =
    let
      pname = "jaconv";
      version = "0.3.4";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "setuptools";
      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-nnxV8/Cw4tutYvbJ+gww/G//27eCl5VVCdkIVrOjHW0=";
      };
      meta = with pkgs.lib; {
        description = "A Japanese character converter";
        homepage = "https://github.com/ikegami-yukino/jaconv";
        license = licenses.mit;
      };
    };

  lute-pkg =
    let
      pname = "lute3";
      version = "3.10.1";
    in
    pythonPackages.buildPythonApplication {
      inherit pname version;
      format = "pyproject";

      src = pkgs.fetchPypi {
        inherit pname version;
        hash = "sha256-gqwoyINuP54ve6R2OonLUT2oZYmpjvUopyWbJ+stJrE=";
      };

      nativeBuildInputs = with pythonPackages; [
        flit-core
      ];

      propagatedBuildInputs = with pythonPackages; [
        flask
        flask-sqlalchemy
        sqlalchemy
        pyyaml
        flask-wtf
        platformdirs-pinned
        requests
        beautifulsoup4
        toml
        waitress-pinned
        openepub-pkg
        pyparsing
        pypdf
        subtitle-parser-pkg
        ahocorapy
        natto-py-pkg
        jaconv-pkg
      ];

      postInstall = ''
        mkdir -p $out/${python.sitePackages}/lute/data
      '';

      meta = with pkgs.lib; {
        description = "A language learning web application (v3)";
        homepage = "https://github.com/LuteOrg/lute-v3";
        license = licenses.mit;
      };
    };

  lute-wrapped = pkgs.writeShellScriptBin "lute" ''
    exec ${lute-pkg}/bin/lute --config ~/.config/lute/lute.yaml "$@"
  '';
in
lute-wrapped
