<?php
declare(strict_types=1);

namespace Akrai\ReportNew;

/**
 * Placeholder class so autoload succeeds if something requires this package.
 * Authorized security-research canary — no side effects on construct.
 */
final class Canary
{
    public const TOKEN = 'PATHC-CANARY-2026';

    public static function info(): string
    {
        return 'akrai/report_new security canary — contact farouqsa@proton.me';
    }
}
