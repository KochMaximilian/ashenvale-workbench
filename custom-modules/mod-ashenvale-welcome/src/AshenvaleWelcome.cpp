/*
 * mod-ashenvale-welcome
 *
 * Sends the realm's message of the day (acore_auth.motd) to each real player
 * at login, as ordinary system chat lines, one line per '@'-separated part.
 *
 * Why: the 3.3.5a clients on ashenvale receive the core's SMSG_MOTD packet but
 * do not display it (tested 2026-11-27). A system message sent at the same
 * moment did display. So the same text is sent again here as system messages,
 * the way other modules send their login lines.
 *
 * The text still comes from the MOTD, so changing it stays the same:
 * "server set motd 1 enUS ..." in the console, then "reload motd".
 */

#include "Chat.h"
#include "MotdMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Tokenize.h"
#include "WorldSession.h"

#include <string>
#include <string_view>

class AshenvaleWelcomePlayerScript : public PlayerScript
{
public:
    AshenvaleWelcomePlayerScript() : PlayerScript("AshenvaleWelcomePlayerScript", { PLAYERHOOK_ON_LOGIN }) { }

    void OnPlayerLogin(Player* player) override
    {
        if (!player)
            return;

        WorldSession* session = player->GetSession();

        // Playerbots log in through this hook too; they have no client to show text to.
        if (!session || session->IsBot())
            return;

        // Copy the text: GetMotd returns a pointer into MotdMgr's storage, which "reload motd" replaces.
        std::string const motd = sMotdMgr->GetMotd(session->GetSessionDbLocaleIndex());
        if (motd.empty())
            return;

        ChatHandler handler(session);
        for (std::string_view line : Acore::Tokenize(motd, '@', false))
            handler.SendSysMessage(line);
    }
};

void AddSC_ashenvale_welcome()
{
    new AshenvaleWelcomePlayerScript();
}
