#include <windows.h>
#include <stdio.h>
#include <stdint.h>

/* --- DECLARATIONS --- */
#define window_width_cs 200
#define window_height_cs 200
#define window_width_px (window_width_cs * font.dwFontSize.X)
#define window_height_px (window_height_cs * font.dwFontSize.Y)

// 1. Main window-rendering function
int Working_Area(void);
// 2. Displaying an error box-message
uint_fast8_t report_error(const char *message);
// 3. Program completion with exit
uint_fast8_t program_completion(void);
// 4. Test cases
void T_output_text(void);

/* --- MAIN --- */
// 1. windows GUI-application entry-point
int WINAPI WinMain(HINSTANCE handler_application, HINSTANCE handler_previous, LPSTR cmd, int show)
{
    (void)handler_application;
    (void)handler_previous;
    (void)cmd;
    (void)show;

    return Working_Area();
}

/* --- DEFINITIONS --- */
int Working_Area(void)
{
    // 1. Creation and displaying the console
    WINBOOL success = AllocConsole();
    HWND console_handler = GetConsoleWindow();
    ShowWindow(console_handler, SW_HIDE);

    // handling console creation error
    if (!success)
    {
        return report_error("Error creating console!");
    }

    // 2. Binding std-streams to the console buffer
    FILE *file_pointer;
    freopen_s(&file_pointer, "CONOUT$", "w", stdout);
    freopen_s(&file_pointer, "CONIN$", "r", stdin);

    // 3. Setting ASCII-encosing for i/o
    SetConsoleOutputCP(20127);
    SetConsoleCP(20127);

    // 4. Saving the original console output mode and setting
    HANDLE output_handler = GetStdHandle(STD_OUTPUT_HANDLE);
    DWORD out_mode = 0;
    GetConsoleMode(output_handler, &out_mode);
    SetConsoleMode(output_handler, out_mode | ENABLE_VIRTUAL_TERMINAL_PROCESSING | DISABLE_NEWLINE_AUTO_RETURN);

    // 5. Setting font size
    CONSOLE_FONT_INFOEX font = {
        .cbSize = sizeof(font),
        .dwFontSize = {8, 8},
        .FaceName = L"Terminal"};
    SetCurrentConsoleFontEx(output_handler, FALSE, &font);

    // handling font setting error
    GetCurrentConsoleFontEx(output_handler, FALSE, &font);
    if (!(font.dwFontSize.X == 8 && font.dwFontSize.Y == 8))
    {
        report_error("Error setting font!");
    }

    // 6. Setting window style
    LONG_PTR style = SetWindowLongPtr(console_handler, GWL_STYLE, WS_POPUP | WS_VISIBLE);
    SetWindowPos(
        console_handler, NULL, 0, 0, window_width_px, window_width_px,
        SWP_NOZORDER |
            SWP_NOACTIVATE |
            SWP_FRAMECHANGED);

    COORD cell_resolution = {window_width_cs, window_height_cs};
    SetConsoleScreenBufferSize(output_handler, cell_resolution);

    // 7. Setting input mode
    HANDLE input_handle = GetStdHandle(STD_INPUT_HANDLE);
    SetConsoleMode(console_handler, ENABLE_LINE_INPUT | ENABLE_PROCESSED_INPUT | ENABLE_VIRTUAL_TERMINAL_INPUT);

    // 8. Displaying the configured window
    ShowWindow(console_handler, SW_SHOW);

    // 9. Testing
    T_output_text();

    // 10. Completion with waiting
    getchar();
    return program_completion();
}

uint_fast8_t report_error(const char *message)
{
    MessageBoxA(
        NULL,
        message,
        "Cell Engine Error",
        MB_OK | MB_ICONERROR);

    program_completion();
}

uint_fast8_t program_completion(void)
{
    FreeConsole();
    return 0;
}

/* --- TEMPORARY TESTING --- */
// TODO: Replace temporary output test with a dedicated console initialization test.
void T_output_text(void)
{
    printf("Window created!");
}
