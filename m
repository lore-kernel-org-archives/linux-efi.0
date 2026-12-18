Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591125;
	b=WCwtmjpRGFzKEsV/CiRRJQEuAgz0piuxh0Y0j9ZdOjAN5YdAxPH2OKSnXIeQidiOESjb
	 pDUoaIpDViTAnBUwGlEJxDMdQ6YA4zFeiKGw+k3RzmMglZzjyJWOJMDbxJR4er4bRwT2G
	 oBLWq+JmzEsW52oB7uWHr55OVjfArdTygDHxnd5vCUOC6ed2hQUEfCIn+kYLBjsU7VUTn
	 pG/rWgRUWs9jDvDtq3dcvyJGXWez+KoAzgjCsRfY6OmJy87kR+BfMEURUSI0QG9ccdbK2
	 LXpuM/WC8GnW8xxbKB1Uv05SblH7loLvcOMtX8Xg6sRF7rRA3WZPpr4agc2zJ0XDnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xpVensndFgUL/B/1EoHJIC9W0kzQB/4cMiJR7Y8nyUM=;
	b=VGXJ6250Q9+tlXE7LxvN4EKpIw964WGQJ2Qwg6rpiUnfjRHFcKWs8r3etMHVWin4zh//
	 ONeRlQXi3DUeVFX2AKsPiTpq+ToCjV9Vp4xyBDCzA2nCOh44sAtcrC58aQBtgzI4eupyP
	 I7Uz/IsQPAqd/rJKaOPOqrGYTkCYCP50AUKMurDcFonsdWEJ4KQ9hur3r2rfO3aPjKdLB
	 J4xu6L3Z8X3bXHlxyNcBw1mg69kOuP8l6oW6KmM+lsFAxfL16KNejHBdP0awEw2alhsWL
	 f2xmhxpW6/juuw/kH+IdvJMP29jtFNPu+xmvGjjyLjG4TmrnQEMqpjKtEfrYEHcarTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUCaYlEV;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06867606A32F
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06867606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUCaYlEV
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4e8cea62795so244107f8f.0
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 02:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591123; x=1798195923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpVensndFgUL/B/1EoHJIC9W0kzQB/4cMiJR7Y8nyUM=;
        b=vUCaYlEVKuyeYM8Oais4fbbbMbImo4JrBoPxG48lMLxzrAVEpNB5kVkzC+l95/UwMd
         sMVH6N7w3l9EfyKeArh4I1QGFdu5T5FepT5jyKjiv3zcDODNjpiYx+oP4CuU9vN1oTq6
         vHq1bk4IqB836EqOSYGpKiiz3/m8NAU0jvP5jNxQq3CTmE71woQbLEIPq2+zaLYQoQee
         MWxj2sO3G08QKt/Q7M+MOhp5gdvDqzVYky+Qv4WnO+HaoKIZF5wl31S1DjIpxqRac4Jy
         VjPiM86t4g6S4nM4YmmDSvZnaCGDGJb+BuHU5IJkU0c1iWEG41FaTgrcdFTAirIOCfjI
         OjZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591123; x=1798195923;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpVensndFgUL/B/1EoHJIC9W0kzQB/4cMiJR7Y8nyUM=;
        b=TtOpQ0JkTvb/r0C4MKlYWIJ5QxARa0LDz/yOn/9aRAr+Lfiii7SOZtQShBYfLPze0H
         mE+R9XdlxuuytZpSULbQncYyF9B4jMw4wzaNIAjLxXEa2T8KUgq+ZNs/oVK8cz0QFVrh
         hvioJ8lTVVKo6hXzZlPx5m9CPYY0DXIEt+zfCJ4JjCcUpuQJTohgcD/dSsK68tbcOWEL
         hG8XdkRV3EDF2J4iVneHovK8ZGZNE3LICk9mR4aHbKj7IFxK13BCMq6ksA9wZgaegf9X
         zSrHyc7AFtwJzRA2eT4aMD7Sw8ccAQ3uPcUOH6Cxot4FjWP84KP+K/T6EY14rhT5r6vx
         tMwg==
X-Forwarded-Encrypted: i=1; AL+hErHA/RkpMnaC8Z7OpYjBzwGxOM/zd8NLTkV0jgo4JQsbleCE4b2oaUK9SRajOYokKyOAm9hmupeirlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh4Yg3tyZ6h0UySt5gEoPmPbJIJuLBTbAcIBGQ04QIde212kLC
	ogVNzt9QvsHyFiCusGN14d7Y0s13UyG+nR0nRCdxJxzHtt4pfhn9wLtr
X-Gm-Gg: AZFdTZfNIgMEnti1B7wlupacXrWvLaOjhdDIdEEOuuYoBWmQh5zjwpQDECQ9FtPAp7X
	ELgQ8tuWkeHfkMeyDL5azEsubcPPISOtL7Svv8KcoyF3h/ti58ZugHnqSrJQa3Fnr6v48YUIyo9
	mPIXo8Bz0U8UWwAKoNN1EcMaGn8IpQPK0uh99g1WMkBeaYkSfkyQol+Cizpw3ASoVJmgznmKBmP
	/uOd3foV+ib6i6MiYwl5dM1q4QfhpMieEnTf8DIbfbqnCpyZVzI6hcqy4Na3qEp9y/9xw/KEZhF
	tv0EYcXCGS/kXLNC12BXd3xUNbpDmJCOS6IxFC2jYtjTXNfVRprmGq5yZ7aN5b74SQdHsi3kuMx
	dYt+Cy2lZ5UNoBAKlBYQuad1+8Nps6rMW8CLJg5ll1jey7QEBssq61YIqwDCGhjy9eWX9CU+PmB
	jLnimZOzwz1ODkkMS3P4S2idl8ezExYC4L4xnaLzH5SoMUfS75nTTrjXi8kWGSwRmaeqFwY8M9P
	vmeqhyzH8nC42Y2EXen69ghvIjZkm/v1DQqG8OOzmRQI76UTqwZgZJm3zVM9Je4E/VnDv7ZBYP3
	LEATUbQpvLrB5F/TLNycsEE5/4xQlKVkCJlvA+D2v5SA7WN5dlsg+PjBfed3LClkdQM5zHHc7ez
	ujPcn8xoESnT74uIDUZGfXLg=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr12472493f8f.6.1797591123134;
        Fri, 18 Dec 2026 02:52:03 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:02 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 0/6] Add splash DRM client
Date: Fri, 18 Dec 2026 11:51:54 +0100
Message-Id: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the eighth version of the splash client. It only fixes two bugs
in patch 4 of v7, as announced in [1], and quiets one message there; the
rest is unchanged. As in v7,
the device tree source and its binding, the placement and rotation, and
the connector orientation will follow as a separate series on top of
this one.

The client draws a splash on every output, including those plugged in
later, until userspace takes over. The image comes from the EFI BGRT or,
failing that, from a BMP loaded as firmware, named at build time
("drm_splash.bmp" by default); with neither, only the background is
drawn, in a colour set at build time. A BGRT image is drawn at the table
offsets, a BMP loaded as firmware is centred. A BGRT whose ACPI 6.2
orientation bits are set is skipped for now; turning it comes with the
rotation in the later series.

Changes since v7
----------------

  - Patch 4: unregister marks the splash before it cancels the work,
    and the work does nothing once it is marked. The callback of a
    firmware request that was still pending queued the work, which could
    then commit to a device that drm_dev_unplug() was tearing down; on
    virtio-gpu that left a GEM object behind [1].
  - Patch 4: the modesets are switched off before every probe. A probe
    that finds no connectors, an MST hub going away for example, leaves
    them as they were, and the old mode was set up again on a connector
    that may be gone (sashiko [2]).
  - Patch 4: a BGRT image that does not fit an output is logged with
    drm_dbg() instead of drm_err(). The BGRT offsets describe only the
    boot display, so any output with another mode fails those checks on
    every hotplug, and only the background is the intended result there.
  - Thomas, I have kept your Reviewed-by on patch 4, as the changes are
    small; please say if you would rather look again.

Testing
-------

  - QEMU versatilepb (pl111, 16 bpp): no image, and the BMP loaded as
    firmware, compared pixel by pixel.
  - x86-64 with OVMF: the BGRT through the new accessors; with
    CONFIG_DRM_CLIENT_SPLASH_SRC_FW=n, with and without a BGRT
    (bgrt_disable), the background alone and no error.
  - i386 without PAE on 32-bit OVMF, with the BGRT replaced from the
    initrd so that it points above 4 GiB: the background alone.
  - QEMU virt arm64 (virtio-gpu, 32 bpp) with KASAN and kmemleak: the
    driver bound and unbound repeatedly, a crafted bitmap offset, and
    the firmware arriving only after the unbind; no reports. With
    lockdep too, over several outputs, tiled displays and the bind
    cycles: no reports.
  - Several outputs, one of them off, and tiled displays from 2x1 up to
    3x3, 4x2 and 2x4 tiles, in several CRTC orders, simulated with
    DisplayID tiled topology EDIDs on virtio-gpu heads. The layouts with
    more than one row and column need a fix to the client modeset code
    that is not part of this series.
  - The error paths, with a debug patch forcing them: buffers and formats
    that fail on one output, work queued while suspended, a restore
    during suspend or with a master, a hotplug with a master, a fill that
    fails, a firmware request made by the work and raced against the
    unbind; no WARN or KASAN report in any of them.
  - New in v8: the case of each fix, before and after: a firmware
    request still pending when the device is unbound (no WARN from
    drm_mm_takedown() with the fix), and a probe without connectors
    forced by a debug patch, with and without scanouts waiting for their
    commit, three runs each, checked on the atomic state.
  - New in v8: a table of 24 BMPs loaded as firmware, one for each way
    drm_splash_bmp_to_scanout() rejects an image (the background alone
    and the expected message) and good ones (top-down, row padding, a
    V5 header, a gap before the pixels, 1x1, as large as the screen),
    compared pixel by pixel; and vesadrm at 24 and 16 bpp, pixel exact,
    for the 3- and 2-byte blits.
  - New in v8: lockdep and kmemleak over all the error-path cases above
    too, not only the tiled displays and the bind cycles; no reports.
  - An AM335x board (tilcdc, 16 bpp), booting over TFTP and NFS, with
    the BMP built in and from an initramfs, an 8 bpp BMP that is
    rejected, and 5 unbind and bind cycles of tilcdc, checked by reading
    the scanout buffer back.
  - W=1 and sparse clean; every patch builds on its own on arm and
    x86-64; checkpatch --strict clean apart from a quoted modpost line in
    patch 2 and the MAINTAINERS reminder on patch 3, whose new header
    FRAMEBUFFER LAYER already covers.

Open questions
--------------

  - Unbinding waits for a pending firmware request, as it cannot be
    cancelled and its callback uses the splash, and it waits under the
    device's clientlist_mutex. Normally the request is long over; with
    the sysfs fallback it can take up to the loading timeout. Not
    waiting would mean giving the callback its own refcounted object;
    I can do that as a follow-up.
  - The BGRT offsets are for the mode the firmware drew in. When KMS
    picks another one, the x86 check taken from efifb leaves the screen
    without a logo, and elsewhere the logo lands off centre. The offsets
    could be used only when the scanout matches the firmware's
    framebuffer, and the image centred otherwise.
  - The splash is a DRM client, so a device using it has no fbdev
    emulation and no /dev/fb0.

Based on drm-misc-next-2026-10-23 (cf5d8e390e2a).

[1] https://lore.kernel.org/all/20261217084051.4035658-1-maximpedraza@gmail.com/
[2] https://lore.kernel.org/all/sashiko-outbox-215973@kernel.org/

v7: https://lore.kernel.org/r/20261116002156.1027726-1-maximpedraza@gmail.com
v6: https://lore.kernel.org/r/20261027135342.2003632-1-maximpedraza@gmail.com
v5: https://lore.kernel.org/r/20261013093243.505776-1-maximpedraza@gmail.com
v4: https://lore.kernel.org/r/20261001195847.141192-1-maximpedraza@gmail.com
v3: https://lore.kernel.org/r/20260510-drm_client_splash-v3-0-a9aee9f0b2fc@valla.it
v2: https://lore.kernel.org/r/20260106-drm_client_splash-v2-0-6e86a7434b59@valla.it
v1: https://lore.kernel.org/r/20251027-drm_client_splash-v1-0-00698933b34a@valla.it

Màxim

Francesco Valla (2):
  drm: client: add splash client
  drm: docs: remove bootsplash from TODO

Màxim Pedraza Padilla (4):
  drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
  efi: bgrt: add accessors for the boot graphics
  fbdev: efifb: move the BMP headers to <video/bmp.h>
  drm/client: splash: pick the image source in one place

 Documentation/gpu/todo.rst                    |   17 -
 MAINTAINERS                                   |    8 +
 drivers/firmware/efi/efi-bgrt.c               |   76 +-
 drivers/gpu/drm/clients/Kconfig               |   80 +-
 drivers/gpu/drm/clients/Makefile              |    1 +
 drivers/gpu/drm/clients/drm_client_internal.h |    9 +
 drivers/gpu/drm/clients/drm_client_setup.c    |    8 +
 drivers/gpu/drm/clients/drm_splash.c          | 1077 +++++++++++++++++
 drivers/video/fbdev/efifb.c                   |   49 +-
 include/linux/efi-bgrt.h                      |   39 +-
 include/video/bmp.h                           |   40 +
 11 files changed, 1347 insertions(+), 57 deletions(-)
 create mode 100644 drivers/gpu/drm/clients/drm_splash.c
 create mode 100644 include/video/bmp.h


base-commit: cf5d8e390e2ac2cfa24a50645efdbb9f0eebe65f
-- 
2.39.5

