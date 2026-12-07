# Login environment shared by POSIX shells. Sourced by ~/.bash_profile.

export PATH="/usr/local/bin:$PATH"

# Rust
[ -r "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Spark, with Jupyter as the PySpark driver
if [ -d "$HOME/spark" ]; then
  export SPARK_HOME="$HOME/spark"
  export PYSPARK_DRIVER_PYTHON="jupyter"
  export PYSPARK_DRIVER_PYTHON_OPTS="notebook"
  export PYSPARK_PYTHON="python3"
fi

# Keg-only Homebrew libraries
if [ -d /usr/local/opt/libffi ]; then
  export LDFLAGS="-L/usr/local/opt/libffi/lib"
  export PKG_CONFIG_PATH="/usr/local/opt/libffi/lib/pkgconfig"
fi
[ -d /usr/local/opt/llvm ] && export CPPFLAGS="-I/usr/local/opt/llvm/include"

# RVM. Make sure this is the last PATH change.
if [ -d "$HOME/.rvm/bin" ]; then
  export PATH="$PATH:$HOME/.rvm/bin"
  # Load RVM into a shell session *as a function*
  [ -n "$BASH_VERSION" ] && [ -s "$HOME/.rvm/scripts/rvm" ] && . "$HOME/.rvm/scripts/rvm"
fi
