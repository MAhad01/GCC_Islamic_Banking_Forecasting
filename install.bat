@echo off
REM GCC Islamic Bank Forecasting - Auto Installation Script
REM For Windows with Python 3.10 and RTX 3050 GPU

echo.
echo ========================================================================
echo GCC ISLAMIC BANK FORECASTING - AUTOMATIC INSTALLATION
echo ========================================================================
echo.

REM Check if in virtual environment already
if defined VIRTUAL_ENV (
    echo Deactivating existing virtual environment...
    deactivate
)

echo Step 1: Removing old virtual environment (if exists)...
if exist gcc_env (
    echo   Removing old gcc_env folder...
    rmdir gcc_env /s /q
)
timeout /t 1 /nobreak

echo.
echo Step 2: Creating fresh virtual environment...
python -m venv gcc_env
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment
    echo Make sure Python 3.10 is installed and in PATH
    pause
    exit /b 1
)
echo   ✓ Virtual environment created

echo.
echo Step 3: Activating virtual environment...
call gcc_env\Scripts\activate
echo   ✓ Virtual environment activated

echo.
echo Step 4: Installing PyTorch with CUDA 12.1 support...
echo   (This may take 2-3 minutes, please wait...)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
if errorlevel 1 (
    echo ERROR: Failed to install PyTorch
    pause
    exit /b 1
)
echo   ✓ PyTorch installed

echo.
echo Step 5: Verifying GPU support...
python -c "import torch; cuda_available = torch.cuda.is_available(); print(f'CUDA available: {cuda_available}'); print(f'GPU: {torch.cuda.get_device_name(0) if cuda_available else \"CPU only\"}')"
if errorlevel 1 (
    echo WARNING: GPU verification failed - will run on CPU (slower)
)
echo   ✓ GPU check complete

echo.
echo Step 6: Installing other dependencies...
echo   (This may take 3-5 minutes, please wait...)
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install requirements
    echo Try running: pip install -r requirements-fixed.txt
    pause
    exit /b 1
)
echo   ✓ All dependencies installed

echo.
echo Step 7: Final verification...
python -c "import pandas, numpy, matplotlib, statsmodels, sklearn; import torch; print('✓ All core packages verified')"
if errorlevel 1 (
    echo WARNING: Some packages may not be installed correctly
    echo Try: pip install -r requirements-fixed.txt
    pause
    exit /b 1
)
echo   ✓ All packages verified

echo.
echo ========================================================================
echo ✓ INSTALLATION COMPLETE!
echo ========================================================================
echo.
echo Next steps:
echo.
echo 1. Make sure gcc_env is activated:
echo    gcc_env\Scripts\activate
echo.
echo 2. Launch Jupyter:
echo    jupyter notebook
echo.
echo 3. Open: GCC_Project.ipynb
echo.
echo 4. Run: Kernel → Restart & Run All
echo.
echo Expected runtime: 40-50 minutes on RTX 3050
echo.
pause
