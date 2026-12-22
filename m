Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950609;
	b=Y1aFeE9frRZSC1esdUMcJ7ZE7OnDJlPmC/DHIrnWhHQp5h2F8ekloKXm1k1lwoBG+KNZ
	 wx6+vnvqT7zENu7pyB82dWffiVfKo0npfS13Wf8+pjMTj9sGjixPjGVTLpbU3wRqSUaJD
	 olUBtEGeals7bQyxEEnEV+fZoZFvl2KiXpU5b2OR3TJ4S1NHhu7diAo7o9iROaialMZg9
	 kn/0tHZqPPCYMVHV3hhnsiu4KmehWMDVfj+TIX9CwXLPQOz4QVGqSKSdTeTVvddF3EH7D
	 yaUBebq1WyjyC2RbrA+g5A48xftaxBeCL1JUIDkf2tJ4gMrT6eyfuBW4knJI9rFo17A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950609;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DeCrr91Qd0xOJ8Ch0SFXc9DbKvpbhhrf9MezNPspmQk=;
	b=sBsGJSL9C85hzEhp/jZdALmNf2k/i/usWJO6APWivPt8xjD3snzNsBN7IVq48+vgD/Mp
	 uz5o6ge/cLctVcS+qR6Qk9bGZSD8VaBxm3iEX2+6ZVDu5Jxuqlx40XHhjyByMV3McCx4s
	 9j8e2RBwpJXwaj+075uz8aq9w3EZ2DmYMJuRMY4veCOH2oqcDHK0wiRrNT+NPOW9k1QDl
	 eHUc9iZFTWotxMM4EOJZPelASoMKS25qxX42JUUNGD8j+p4iEM2wL5cHNUzG4SMD7Epwl
	 R17rSXQOH/rLXHqO8hTq0/zRw0Ika8v3xbxpyy0BKG5/HpT21tWNSnkeJxmJA46IAnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuOyt7nC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7083606A33D;
	Tue, 22 Dec 2026 14:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuOyt7nC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797950609;
	b=CEsC7H6tHFkFsqBEKcCC9W3PT6IH67Xf1iwXR8su+7z6D4U6xoGO7zwavvKkwixKbdcb
	 qwJ3fgEG/Dwod0/1E6SQqCsk2P8VwmbRO10cGzDkptXK7HIBtDE5WHFQiYxYeZP/QmwzU
	 u2JvN+W9bCzSm/gFu3v5FwfoeZuqwL7Clxwzn+Oeidz1ZIkvt4Z/MVvMNULMfA3oUVB4f
	 d+OS5CFN2lXhdp8QKn6HuNUTRRkVcijsXyXfH6dFgMEVVYTsjeGEYzSpPxdb9K/FwC/UW
	 Fzm6Dqmy8BoC730unDy2o+IvF/NCIp6loEgB7OcnSUmW/gqv8yktcNE5kcoZ11rxn3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797950609;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DeCrr91Qd0xOJ8Ch0SFXc9DbKvpbhhrf9MezNPspmQk=;
	b=cAU/LVVfpix7faFTpuXmspT6jaRQRaQx6JcTVyvf5Tkh2Z2bBtBcH+kohBEbX+m5c5UT
	 T7t3uJ+yDZsUI6bpph8Ijw1ELrFB9QIJ5WXOr+X4pSFXKgGBPMg5AdEUbcUqcXIN6vsv/
	 veahOuQshMBm7xdkaGsN/R55H+jrtdNduquZ5QT2dLHruYt2IHFiEra53RGp/aneO9aCa
	 Z+Pr7wevLXsJRnoM3EnUFNSHFl6Fd1rkEeLfqNjSfwMAEUdw15Xyqv6Y+03w0ngVoFYxK
	 dev6h5L935G4i+sLZGSAPT0U6GYm+6Y94uFumPK8SRPfPMPQpDHQzT/BfQVL4T1fUgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC9881F000DA;
	Tue, 22 Dec 2026 14:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950609;
	bh=DeCrr91Qd0xOJ8Ch0SFXc9DbKvpbhhrf9MezNPspmQk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JuOyt7nCsB4jbDL9Rk9QAnqJJKYDUsG5CVI19YX/+YZ8RIFehRYsXCw0vaUlccW1G
	 9Jq84Bmyr7yr/o6Al0UGSyMQC5OCZACCFVv5PrenlgHqmH8SObnb1VAqAlcFcejvN/
	 kv79FgxoHHTeciywZ3VtzWW7wgzm5OaVNE46M4lW+jftBFy8Qd3yft+yzZ/85b51AD
	 AxchisbqEAK+lPVnF2KJ/cENIKUCF1GjCWzVbVLTC6Keim4bF3Z0KExOyltxKERc7Q
	 /lbpid5zNGHKNnI9GCSKEtfd9kfYcEpbChdf2ds0B8im11pa/wzsBxjAsYbKmL7FHi
	 ziHhymVk5ElCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68FC056847;
	Tue, 22 Dec 2026 14:43:28 +0000 (UTC)
From: Zaid Al Shareef via B4 Relay <devnull+zillowez.proton.me@kernel.org>
Subject: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
Date: Tue, 22 Dec 2026 17:43:14 +0300
Message-Id: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JSwqAMAwFwKuEtzZQA1bpVcSF2qhZ+KEFKYh3F
 5ztPMiaTDMCPUh6W7bzQKC6IszbeKzKFhEI4sTXIsKl86yL8W5FIy9WNHMrjffTHJ1rHCrClfQ
 PBOqH9/0ABTSkg2UAAAA=
X-Change-ID: 20261222-x86-efi-mixed-fixes-72566bcd0050
To: Ard Biesheuvel <ardb@kernel.org>, x86@kernel.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zaid Al Shareef <zillowez@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1591; i=zillowez@proton.me;
 h=from:subject:message-id;
 bh=587DPEUc+ecyTsHolT/8Xr3JhjV7mygTJd/XSKGYyoE=;
 b=owGbwMvMwCW2Q1y7tq7yKhvjabUkhmytnn5HwRMyjCY8bVIurNUTxb1WSVxbzVjyyf7Z1C0cm
 2ZPsm/sKGVhEONikBVTZJG/utz9VqB0oG5ZvxbMHFYmkCEMXJwCMBGrJwz/08ysehaH3lsZn2LE
 63rrFf+eUIZuGc79cxyXydY9dDN8xcjwj9t3Gqfg/eub4vd2zKt7YD7vsOXXHTvXyUaqLS9eG3G
 cGQA=
X-Developer-Key: i=zillowez@proton.me; a=openpgp;
 fpr=1FD5A747DA511B512D768F2AB8172B7D7E79D506
X-Endpoint-Received: by B4 Relay for zillowez@proton.me/default with
 auth_id=1965
X-Original-From: Zaid Al Shareef <zillowez@proton.me>
Reply-To: zillowez@proton.me

A 64-bit kernel booted by 32-bit EFI firmware (mixed mode) can hang or
crash early, with a black screen, when the machine has RAM above 4 GiB.
There are two independent causes, both of them a physical address that
the 32-bit firmware only gets the low half of:

 - the memory map passed to SetVirtualAddressMap() can be allocated above
   4 GiB (patch 1);
 - KASLR in the decompressor can place the kernel, and with it the
   trampoline the firmware returns to, above 4 GiB when the boot loader
   does not go through the EFI stub (patch 2).

Both were found while debugging why a distribution's ISO did not boot in
QEMU with IA32 OVMF. I have not reproduced either on real hardware.

Testing: with both patches on 7.3.9, the ISO booted 4 out of 4 times in
that test. The patches apply unchanged to v7.4, on which this series is
based, but I have not booted v7.4 with them.

An AI coding assistant (Claude Opus 5.5 in Claude Code) helped to find the
causes and to write the patches, as each changelog says.

Signed-off-by: Zaid Al Shareef <zillowez@proton.me>
---
Zaid Al Shareef (2):
      x86/efi: Allocate the runtime memory map below 4 GiB in mixed mode
      x86/boot/KASLR: Keep the kernel below 4 GiB on 32-bit EFI firmware

 arch/x86/boot/compressed/kaslr.c | 15 +++++++++++++++
 arch/x86/platform/efi/efi.c      | 10 +++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261222-x86-efi-mixed-fixes-72566bcd0050

Best regards,
-- 
Zaid Al Shareef <zillowez@proton.me>


