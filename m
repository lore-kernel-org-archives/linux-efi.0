Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950610;
	b=LRzRUBEjvA3QkFdeV6HBpHuLaMp1veA3/carnJa6Iymr3ynZP/GB9D6CHFgFvxMWAeQk
	 ziJ1yHK/O7z/yMOnpJ0PgD9iJsC/4djCoV/d4X/VyIhpsXQ139f9LfSnetX62XOzbc961
	 A0gbOpkZgmefCwwUz2OPSetpA63HR+0hQtF52uDaI/wXIKs5Zm0U6Nun4rsXFjKBlUVv7
	 4Ey1/maujk7qa9WMemMRE5Wx2/YDcwgvhVr2HzpjSu4pqWrH2IFlqIWBUcUzjpX2o7ldY
	 TuMVSYgbPQ7Fx8KdCfY5C15Z+HnFY0NlszlYTVBWbceohbtfaGQxRMSRv6DUKRw1JLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950610;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pwoO4aDNwWviexH/q+aAdXbXay1s/hEKpkjf6OcyTPg=;
	b=VtgyicIb8q3vO7aX7HCrNv1U9JqIuv1qt3G3yOhXjNaoUUT+ZkPJNJvxzFM9SaBhNJ4h
	 vXnFz7TiPq2aXnPXPty/bt0CaCCPCV1ZOTxPBAPOo4u/yqb6goHaytBjmarFORepPSryu
	 4CwywazAtyYVKHjxJrHHrbQw3gyxp+4JBCHzVFJhhJvu3qFpYv5DTHoIaIY6F3HIvEUgG
	 SyX1X5LFysgT0YNwnQYeY/nTh8m+75twZtYd9UsYfQhSn2BuBu0gjh7qE+n4oDKFa2JDw
	 cnC5EPKJjs+4BeLD9TZhJ9tJclsbS2FOtW3wiVkyhQs/qQw+glFb/Mb8H7ZohdgM2Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZzoeOcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA6F606A68C;
	Tue, 22 Dec 2026 14:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZzoeOcj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797950610;
	b=JXkJyNktTyJcZLE4ac9ATR/TWhTH8aeM/YF30WRUNhRaf8PQVghNTwXR38GQZJiDXY0J
	 PH1sSB0459UzbhK+iE4wcPnTfj4luBx/tRJ+Q3GgLBvUI0yWh0iEQUUo7XlmiOF6A8WRJ
	 FLudU+TnwJK3EskV00rLuHekUYYM2QN9kwLHzUK2Ra0DNmyUIm1qyA4sRoShL3vz3b2e7
	 1S+gbDuiYFJsi8wY3tTKIua2y3iyORWg8wr2qw08CnLpjBN7YqoZ/iUHdBalRk+vORnX+
	 SBW7eKyarJjBPmPz1GfRdJM6jpd5Mif1NG0AaO4RgK0CLmwx438kYF/uRb+/cb9RgsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797950610;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pwoO4aDNwWviexH/q+aAdXbXay1s/hEKpkjf6OcyTPg=;
	b=2OJaMkufKVMpcdSTQE7Ej7VLhoAjMydzTwC66gs38v3fQr/eJO9ma3EAb/e/y7RMFVNo
	 aHDzVT285NpZ+8m3jArtzskffjISi+aDPk9vq7tfpPWm2GzvkYTSs159spOq1FQFSW0MJ
	 dz6mYOnTZVWb7Ji6ECd11IcFXHSoXuXnFkiAJP7EHsv458++828/qCUhJbsg2wvOYgyKP
	 wtSPWPC3NOrjp/Zsfh5wMSRiKelb7oEyM2O5QAxGnTU1LPiymdtjBSovcnCGtJzkaJuTL
	 JBjSBBoZDvA9Dopa+E9CRZNPMGtjj9rJvsZbwPsvmyDb99P81AQdxJOlXyhPDGmZ1EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9A251F000E4;
	Tue, 22 Dec 2026 14:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950610;
	bh=pwoO4aDNwWviexH/q+aAdXbXay1s/hEKpkjf6OcyTPg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jZzoeOcjo8EvpOgZYYGinE23XI0QndBqNf4A3mBVsyFKaxh6SnLQFztFnonMfiKMq
	 ydj0aeX0CkUuEHkuUbbgBRi/ZTjaJ/NiBdxp2S+UtKBVrcQoQwpwtKv6NndK23bNQN
	 DKx/vLOZZVZxXzAs4/t9WKCPtnCgiQ3y6g+n8/htTu44vGlb9/rGybV+XM4TC1fGvs
	 7/P0Xc7+ZIT1pliv9EUloi3GEI967SWhYeu22oiSwLj5pnPsPXgOQh21tUSbVPJY/+
	 5GiCe8wcMjKD8rKaGgRmTDq+BKJfLcp5FhYbn1y8sWn9nAh/m3RTilaYt+sX0qi+To
	 PrFd4f3ISEETQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4204456842;
	Tue, 22 Dec 2026 14:43:29 +0000 (UTC)
From: Zaid Al Shareef via B4 Relay <devnull+zillowez.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:43:15 +0300
Subject: [PATCH 1/2] x86/efi: Allocate the runtime memory map below 4 GiB
 in mixed mode
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-x86-efi-mixed-fixes-v1-1-80ec5efaa978@proton.me>
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
In-Reply-To: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
To: Ard Biesheuvel <ardb@kernel.org>, x86@kernel.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zaid Al Shareef <zillowez@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2209; i=zillowez@proton.me;
 h=from:subject:message-id;
 bh=icnAiC03c5rZIR8kIq3o4HWB7oX63LjyqpwWB6Iidas=;
 b=owGbwMvMwCW2Q1y7tq7yKhvjabUkhmytnv7UR723s0/8mOzVtC778i1mn3/VWn91sh6d+mur3
 CSa8qqko5SFQYyLQVZMkUX+6nL3W4HSgbpl/Vowc1iZQIYwcHEKwEQuhzD805T8ZrF2vuTugocn
 /aR6Wu8qsAdXJ67f1lEV5pJ8/EqAJMP/wGPWi9sL70T3vPr2fknLU5MJ99RONN4QkN3wiSUhblU
 oOwA=
X-Developer-Key: i=zillowez@proton.me; a=openpgp;
 fpr=1FD5A747DA511B512D768F2AB8172B7D7E79D506
X-Endpoint-Received: by B4 Relay for zillowez@proton.me/default with
 auth_id=1965
X-Original-From: Zaid Al Shareef <zillowez@proton.me>
Reply-To: zillowez@proton.me
Content-Transfer-Encoding: 7bit

From: Zaid Al Shareef <zillowez@proton.me>

__efi_enter_virtual_mode() passes the physical address of the map built
by efi_map_regions() to SetVirtualAddressMap(). In mixed mode, the thunk
passes only the low 32 bits of each argument to the 32-bit firmware, but
realloc_pages() allocates the map with GFP_KERNEL, so on a machine with
RAM above 4 GiB it usually ends up where the firmware cannot reach it.
The firmware then takes whatever is at the truncated address for the
map.

As mixed mode maps the runtime regions 1:1, firmware can get away with
this: the pointers it fails to convert are already right. Debian's IA32
OVMF, an EDK2 release build, boots. Builds with assertions enabled do
not: with QEMU's IA32 OVMF (edk2-i386-code.fd, a debug build), a guest
with 4 GiB of RAM or more hangs in SetVirtualAddressMap():

  ASSERT_EFI_ERROR (Status = Not Found)
  ASSERT .../ReportStatusCodeRouterRuntimeDxe.c(358)

It boots with 3 GiB, or with mem=3G.

Allocate the map with __GFP_DMA32 in mixed mode, as
efi_setup_page_tables() already does for the mixed mode stack.

The cause was found, and the patch and this changelog were written, with
the help of an AI coding assistant (Claude Opus 5.5 in Claude Code),
while debugging a distribution's 32-bit UEFI boot test.

Fixes: 4f9dbcfc4029 ("x86/efi: Add mixed runtime services support")
Cc: stable@vger.kernel.org
Signed-off-by: Zaid Al Shareef <zillowez@proton.me>
---
 arch/x86/platform/efi/efi.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index f569d9a7..f5ec2128 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -571,9 +571,17 @@ static void __init efi_merge_regions(void)
 
 static void *realloc_pages(void *old_memmap, int old_shift)
 {
+	gfp_t gfp = GFP_KERNEL;
 	void *ret;
 
-	ret = (void *)__get_free_pages(GFP_KERNEL, old_shift + 1);
+	/*
+	 * The physical address of this map is passed to the firmware, and
+	 * 32-bit firmware only takes the low 32 bits of it.
+	 */
+	if (efi_is_mixed())
+		gfp |= __GFP_DMA32;
+
+	ret = (void *)__get_free_pages(gfp, old_shift + 1);
 	if (!ret)
 		goto out;
 

-- 
2.56.1


