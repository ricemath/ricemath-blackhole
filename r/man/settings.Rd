\name{settings}
\alias{settings}
\alias{settings_from_file}
\alias{settings_from_env}
\alias{set_default_settings}
\alias{settings_set}
\alias{settings_get}
\alias{settings_validate}
\alias{settings_yaml}
\alias{describe_settings}
\title{Settings of the package}
\description{
\code{settings()} gives a copy of the settings of the package: the defaults, then the file that
\code{RICEMATH_CONFIG} names, then the variables \code{RICEMATH_BLACKHOLE_*}, read when the package is loaded.
No other file is read. The C library parses all text. Named arguments of \code{settings()} and
\code{settings_set()} replace keys: a number, \code{c(value, std_dev)}, or the name of a set (text).
}
\usage{
settings(...)
settings_from_file(path)
settings_from_env(environ = NULL)
set_default_settings(settings)
settings_set(settings, ...)
settings_get(settings, key)
settings_validate(settings = NULL)
settings_yaml(settings = NULL)
describe_settings(settings = NULL)
}
\arguments{
\item{...}{Keys and values.}
\item{path}{File with the YAML text of the settings.}
\item{environ}{Named character vector; the default is the process environment.}
\item{settings}{A settings object.}
\item{key}{Name of a key, for example \code{constants.speed_of_light}.}
}
\value{A settings object; \code{settings_get} gives \code{c(value, std_dev)}; \code{settings_yaml} gives text;
\code{describe_settings} gives a data frame; \code{settings_validate} returns invisible TRUE on success
and signals a \code{ricemath_blackhole_error} on invalid settings.}
