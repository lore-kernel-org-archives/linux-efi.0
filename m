Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849149;
	b=puqqRp/o+zQ7cSp2Ah9Y/0QIGEsJKQpQnDz35AB5EXEWw/Nx0AaHJTo6qlH2ZgtbGOrs
	 C+bb0ATJlHiP8JJAjwvQfWbo3jZuHl9Zc9inbQ+uy9CGrODAtkscC5IEcAVpWy5hmAEmO
	 qOGBDdBlaHGH8r2BhkKp4wU/2uZCjMU2w/e0kqE5j7bN1d/6oMarGCfEFkyL/fFusCYlK
	 X3Dtiiw/VzXSC348FGrvpU+xPAQLyQFExr3yd7NA9c9YiPS5BI1EKqOgmpzHYosxHw3jn
	 9eBnMRYrrTd6WELfvHYtbTd+ShVVrLXVEarLtDZaRWBmFdzixJUmqiF+9pk0ZzbZVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Developer-Key:
	 X-Developer-Signature:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VzSgsh91CiP2/9OOE1ANC1HWvOxFqaw47xZn1P4EDrI=;
	b=vYC0cRAGkZxL5LwzFji4hSpfBOV397u8yQZmR81TLiQ3nFZaD+9QxVGbl1ofyt/INcxc
	 JnazowMeouBq5hzDvmbbPZ61gsgdAwV37/SobQuF2w7Hzp/nFlX4EV5jWAqwkapDQ/XDI
	 hFfpYtthuL71wrYQXoyNrzLiDW9Ag9nIAJFdAWR4GWQ/yNqDfSIwofflJmx6VAA/XQnuf
	 jt13DQ0QpeGlsdydjV/CyVbupdNyIZwza+bd7LMK+kiqTSbwYx8351Nd5TYEeqcnjXmhy
	 Rxn8ZhU/xnoC+6z/wYVg7JJCCIpItOBa3Tcsuw8nEhUEtvlO9adTNlsirhMEE0DQnaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ardb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=opw+9DR4;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D69C606A31A
	for <linux-efi@vger.kernel.org>; Mon, 21 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D69C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ardb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=opw+9DR4
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso10042835e9.3
        for <linux-efi@vger.kernel.org>; Mon, 21 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797849147; x=1798453947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VzSgsh91CiP2/9OOE1ANC1HWvOxFqaw47xZn1P4EDrI=;
        b=opw+9DR4NW/M/j1tOIOQBJgx4cEYz6nAsdqCxg63iyH8GvpQCMBW6MpHu0MKyP42TP
         nJI9t+zAltvOmkK5H9HZpgGVlHnZsgfdDPYKXOXYuCgnkmZYukhJ9V4MAJqFYMvEoMIG
         gBAccS3uQH2c/N1fxpUcVWMy5GD//zPutqf5v4hYlodOmAPjGNEhjYAQLVsqBpEONM3r
         LUaOj57jo98UZkk2ioETMQnnTrc56bLcCXz+NTRLnGTK00Pl8D6KKJJsKDdPHgYeOMtC
         ZRJXKAw/V512QxjdAFP/2HCK0vacXxf8p7P73/4QHG0CIsWn/6c5kKvcfQT7dzYivB7z
         ImnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849147; x=1798453947;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VzSgsh91CiP2/9OOE1ANC1HWvOxFqaw47xZn1P4EDrI=;
        b=q6WjJNMuOjhhgmx1JR5DWBzGGMHV4lbkuch6FwYaUmwZNZV00LPmWOgkRUWrNKUD1X
         Rqh3RM1x4pqoZkaFm9e3f8El5Wa+LQofFJM0ps1WXgQp9DQXo5JyWrXXS+TTh2N7JXO3
         KXF8JI6i2SS2w14KXvdGVLQvASp5mo9DKd+kSW6+5vTlr+F7TcmZpqxby9Cad6ME2wPH
         7xScuEdHiCVfxc5qf0cY8Wt/OX0PUeHOHymSGIBAVGz6zn7zWp6vVDDJ2IEM35KDEO+6
         yLO5tUaivKmzobltHMnWhHTynWIvOpDi8SfaXXQOYfI/2XpDTcOndGrf71YzJ+e88V/F
         i+1w==
X-Gm-Message-State: AB4q+uGibqbmPeOmoHzdg1UwXJekroBK7NFTC3vuqjayilCYVVg5ZZX+
	5X0aOicRrwk86Jf04s5Zh3lKVEwkgB677Clr/uoi83vB5+KiI096EiV9t4F651Ff3LirgtoCKA=
	=
X-Received: from wmbjh14.prod.google.com ([2002:a05:600c:a08e:b0:4bc:2e4d:f31d])
 (user=ardb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:4e0c:b0:4bd:cb11:77bc
 with SMTP id 5b1f17b1804b1-4bdcb117860mr11828585e9.28.1797849146534; Mon, 21
 Dec 2026 02:32:26 -0800 (PST)
Date: Mon, 21 Dec 2026 11:32:13 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=ardb@kernel.org; a=openpgp; fpr=F43D03328115A198C90016883D200E9CA6329909
X-Developer-Signature: v=1; a=openpgp-sha256; l=7215; i=ardb@kernel.org;
 h=from:subject; bh=GUn4WVxIV1F45eBRStWHMAvvvN2Z/82CcyC7QnJPYRU=;
 b=owGbwMvMwCVmkMcZplerG8N4Wi2JIVuTwaB8o0Pw4gZ1+YKmoM0nLG0aV25YKuAlk7bo0jGuy
 RpZ2Vc6SlkYxLgYZMUUWQRm/3238/REqVrnWbIwc1iZQIYwcHEKwETWTGT4K+fUzua0zeW8L7fu
 X1utRz95fh7w23L1zUvf6nvJy2YkhzAyTAzhKP3W88LIb/sWf42pejm+zrK5vEu+6hjVOf2Kn8v AAAA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221103215.3309442-2-ardb+git@google.com>
Subject: [GIT PULL] EFI updates for v7.5
From: Ard Biesheuvel <ardb+git@google.com>
To: torvalds@linux-foundation.org
Cc: linux-efi@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Ard Biesheuvel <ardb@kernel.org>

Hi Linus,

Please pull the EFI updates below. There is a minor conflict with the arm64
tree, where both sides delete unrelated definitions from the same file, so =
the
resolution is straight-forward.



The following changes since commit 3285c9db0ff45b86ef80297627450402bc30f614=
:

  efi: pstore: Make pstore_disable parameter read-only again (2026-11-27 23=
:33:06 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-next-f=
or-v7.5

for you to fetch changes up to d6ff1d6e0c36b15dd6c2e99cc62aa37c1d1b37aa:

  efi/libstub: Mark the hex digit table as nonstring (2026-12-20 11:07:14 +=
0100)

----------------------------------------------------------------
EFI updates for v7.5

- Replace linker hacks across architectures with a single
  'efi_image_info' descriptor that exposes properties of the loaded
  image (base, size, code size, etc) in a uniform manner, regardless of
  whether the EFI stub is linked into vmlinux or into a separate zboot
  loader.

- Bring back runtime en/disable of EFI pstore in a saner manner.

- Tidy up the EFI zboot header. This is prepwork for supporting ELF
  payloads.

- Prevent unaccepted memory from getting lost when support for special
  purpose memory (EFI_MEMORY_SP) is enabled.

- Fix broken statfs() rate limiting on efivarfs.

----------------------------------------------------------------
Ard Biesheuvel (26):
      riscv: Use _stext not _text to denote the start of kernel code
      riscv: Make _text point to the start of the kernel image
      efi/riscv: Rename __init_text_end to __inittext_end like other archs
      efi/libstub: Avoid _end section marker in library code
      efi/libstub: arm: Size the decompressed kernel allocation precisely
      efi/libstub: Avoid reserve_addr/_size in efi_kaslr_relocate_kernel()
      efi/libstub: Capture loaded image information in struct efi_image_inf=
o
      efi/libstub: Pass kernel entrypoint down to efi_enter_kernel()
      efi/libstub: arm: Simplify handle_kernel_image()
      efi/libstub: Drop reserve_addr/_size params from handle_kernel_image(=
)
      efi/libstub: arm64: Use struct efi_image_info to access image propert=
ies
      efi/libstub: loongarch: Use struct efi_image_info to access image pro=
perties
      efi/libstub: riscv: Use struct efi_image_info to access image propert=
ies
      efi/libstub: Make efi_remap_image() return efi_status_t
      efi/zboot: Disentangle efi_remap_image() from efi_cache_sync_image()
      efi/libstub: arm64: Drop zboot code_size hack
      efi: Make config table based primary display handover ARM-only again
      Revert "efi: earlycon: Reprobe after parsing config tables"
      efi/zboot: Eliminate unused code from the zboot executable
      efi: Tie 'efivars' pdev lifecycle to generic efivars
      efi: pstore: Convert into a platform driver for 'efivars'
      Merge branch 'efi-pstore-fixes' into efi/next
      scripts/Makefile.lib: Capture decompressed size in ZSTD22 metadata
      efi/zboot: Use ZSTD frame header for uncompressed payload size
      efi/zboot: Expose in-memory payload size in header
      Merge branch 'efi-zboot-metadata' into efi/next

Haocheng Yu (1):
      efivarfs: initialize statfs ratelimit flags once

Haruki Maekawa (1):
      efi/libstub: Mark the hex digit table as nonstring

Kiryl Shutsemau (Meta) (1):
      x86/efi: Handle EFI_UNACCEPTED_MEMORY in do_add_efi_memmap()

Thorsten Blum (1):
      efistub/x86: Use struct_size() in preserve_pci_rom_image()

Uwe Kleine-K=C3=B6nig (1):
      efi: efi_embedded_fw.h: Don't include <linux/mod_devicetable.h>

 arch/arm/boot/compressed/head.S                    |  3 +-
 arch/arm/include/asm/efi.h                         | 15 +---
 arch/arm/kernel/efi.c                              | 27 +++++++
 arch/arm64/boot/Makefile                           |  3 -
 arch/arm64/include/asm/efi.h                       |  2 -
 arch/arm64/kernel/efi-header.S                     |  2 +
 arch/arm64/kernel/image-vars.h                     | 14 ----
 arch/loongarch/kernel/efi.c                        | 20 +----
 arch/loongarch/kernel/head.S                       |  4 +-
 arch/loongarch/kernel/image-vars.h                 |  6 --
 arch/loongarch/kernel/vmlinux.lds.S                |  1 -
 arch/riscv/include/asm/efi.h                       |  2 -
 arch/riscv/include/asm/sections.h                  |  2 +-
 arch/riscv/kernel/head.S                           |  1 +
 arch/riscv/kernel/image-vars.h                     |  8 --
 arch/riscv/kernel/setup.c                          |  2 +-
 arch/riscv/kernel/vmlinux.lds.S                    |  6 +-
 arch/x86/platform/efi/efi.c                        |  6 ++
 drivers/firmware/efi/earlycon.c                    | 16 +---
 drivers/firmware/efi/efi-init.c                    | 24 +-----
 drivers/firmware/efi/efi-pstore.c                  | 87 ++++++++++++++++++=
---
 drivers/firmware/efi/efi.c                         | 72 +++++++++++++++--
 drivers/firmware/efi/libstub/Makefile              |  5 +-
 drivers/firmware/efi/libstub/Makefile.zboot        | 36 ++++-----
 drivers/firmware/efi/libstub/arm32-stub.c          | 90 ++++++++++++++++--=
----
 drivers/firmware/efi/libstub/arm64-stub.c          | 37 ++-------
 drivers/firmware/efi/libstub/arm64.c               | 22 +-----
 drivers/firmware/efi/libstub/efi-stub-entry.c      | 33 +-------
 drivers/firmware/efi/libstub/efi-stub-helper.c     | 15 ++--
 drivers/firmware/efi/libstub/efi-stub.c            | 26 +++++--
 drivers/firmware/efi/libstub/efistub.h             | 84 +++++++++++++++---=
--
 drivers/firmware/efi/libstub/fdt.c                 |  5 +-
 drivers/firmware/efi/libstub/image_info.S          | 19 +++++
 drivers/firmware/efi/libstub/kaslr.c               | 45 ++++++-----
 drivers/firmware/efi/libstub/loongarch-stub.c      | 21 ++---
 drivers/firmware/efi/libstub/loongarch-stub.h      |  4 -
 drivers/firmware/efi/libstub/loongarch.c           | 11 +--
 drivers/firmware/efi/libstub/primary_display.c     | 56 --------------
 drivers/firmware/efi/libstub/riscv-stub.c          | 29 +------
 drivers/firmware/efi/libstub/riscv.c               | 16 +---
 drivers/firmware/efi/libstub/vsprintf.c            |  3 +-
 drivers/firmware/efi/libstub/x86-stub.c            |  3 +-
 .../firmware/efi/libstub/zboot-decompress-gzip.c   |  7 +-
 .../firmware/efi/libstub/zboot-decompress-zstd.c   | 19 +++--
 drivers/firmware/efi/libstub/zboot-header.S        |  8 +-
 drivers/firmware/efi/libstub/zboot.c               | 41 ++++++++--
 drivers/firmware/efi/libstub/zboot.lds             | 15 ++--
 fs/efivarfs/super.c                                |  6 +-
 include/linux/efi.h                                | 12 ++-
 include/linux/efi_embedded_fw.h                    |  2 +-
 scripts/Makefile.lib                               | 10 ++-
 51 files changed, 543 insertions(+), 460 deletions(-)
 create mode 100644 drivers/firmware/efi/libstub/image_info.S
 delete mode 100644 drivers/firmware/efi/libstub/loongarch-stub.h
 delete mode 100644 drivers/firmware/efi/libstub/primary_display.c
