/*
 * Loader for mod-ashenvale-welcome.
 *
 * The core's module CMake calls Add<folder name with '-' replaced by '_'>Scripts(),
 * so the folder must be named exactly "mod-ashenvale-welcome" for this function to be found.
 */

void AddSC_ashenvale_welcome();

void Addmod_ashenvale_welcomeScripts()
{
    AddSC_ashenvale_welcome();
}
