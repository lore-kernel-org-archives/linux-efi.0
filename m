Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950611;
	b=yAgrRRK6DOMyfz6Bc6Pi7ZAG4oQAoFkHq1C8Pi1xeL5mf3e/CFDRDIjbrT2WIvxyAX44
	 fY6HiX7m6OZkjM/k96uLw4HliRoiVQiYi0UzQWyF+NN15qPwDoTmqCPyQ59EU9gJaSC6G
	 lIJK975Vrmp0dgcx5GITymAXfsnxG2PDPB++kbATrBVW3s52Wn52mOdzV/UB8JN87gsXj
	 683ZYByuTbBESOsBquFTgN4p2sd72WpZx9j9YVlq/gnuUi4Bz7qnUpgjIMi9yOnqySrUj
	 tY87zFr3AjEUN5OMFaSmuKX+BOWk1QzdDew+0LE3xJH80FC2sSXEFG4QhqEMwW57TTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CWSLKP16+T/rqt3rg7fzK1F146ZHY3v26OONU8TDFMc=;
	b=Y26TP84Au9rWw4ZKcybKqYPrypE+y3AhjC45SJ2nqLDBZYXPNLLxPR4Z34BMBtdOSniT
	 xlQW8eTeWHfpNminTaHGAdYLGx9z1DtjEA5t+dt8CgcVU0KpXlsUUSEh1ro5RYty5c9p0
	 kHeHFKuQA3MPI/c/2ib2vtIxjw4WOZVAH65yxztUhNbU/74N9jGME1ZWKizEBGC8HXeNR
	 w6rRbHpTd3t6I+jGZKsgu5BpAL0mMB04spE9TGW862L9eXxWEh5Jt6HIUE6WW4ALm8DDE
	 HME5RpB8JTyAF5/enzumZk0ww9xmn9Q4bhwACLhaxMSTqBiuDz84/vHFsounKOqzlnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jsiu/aRC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D44606A6A0;
	Tue, 22 Dec 2026 14:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsiu/aRC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797950610;
	b=0+vQvRsPjyroeIjIr0/iiuiKTMdK8tiHkMJ8NNVpWJz+aeKg/9xjr9h/V9gkRioAYqMY
	 WS9CMiO7YBeflNjEa6Ax9Lgbf+GuI/egZ1Tq2K4jHtdOT7fO1STF/p2/mbmZDZ2fKp2eQ
	 7I/EUhOt9NF9P2YegNY3d1k5nwMg3sbyFvTg4CK3Cdo8cFw49jELN9pwDiWdWT9Er7vEh
	 qdepNaZf9kdOsrjcoWX/0GougCqYsCREKiJe7eILOHwwykJ5WltAudS0ktnhIIDL0+ceq
	 +G2bzgkqD+VpDhpu0SDAqVqPadSBEq+8yFiv+oON/pnOK5J9DTDw8z6/vZrwe6R/vuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797950610;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CWSLKP16+T/rqt3rg7fzK1F146ZHY3v26OONU8TDFMc=;
	b=ehLL5vYriC02NuipObM8ouARyPATxepgtGmNUO7FleM/I0OGBlWTAfHA/CLCa1L4WjSd
	 cVQ7V6QLNa33ciWa1XLoWop54l+yKB5tfY9ntNNMN46AP0Pd8vvFVLFEQ8sapOYsjXzBf
	 0hlRCj5MF1zWvSRDIle++PMYLifB1a39HAw/CFFiqeGD8ortTLmhGUXE9ihXY7IP6b2lE
	 J6wmjB91kq+l/9im6XcTrau4rbPdn3qkUuD/fdUqXbzXTzy18aKph8FexLdZNF3/kdJer
	 +VC6KIUzOCRXexdKOl7bL2p0EqjCE5+zAvjVriij61N4zxMGxe2RrQdWGFzASCdzc+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02F6E1F000DA;
	Tue, 22 Dec 2026 14:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950610;
	bh=CWSLKP16+T/rqt3rg7fzK1F146ZHY3v26OONU8TDFMc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jsiu/aRCDobMWnD1cpqKPxAnMW2MRYyvWo8/3esUkLSnx7PKdndlMC5HWX37ydk8z
	 VaHOwqZHyAjaHq4w0uLcskHAdim7LileDNjmu/A56/PqQHFL6sRcoHP0EKrwdTOxQM
	 v6Q4ufvpe1ruq9nPxQl2jBEgxhAXdXYpSn8j0HCVJf6q2h/KMxXfkLw7hxuhp9RABJ
	 rFnajFqRCoUBiz+ASTIHcEg8DqA8yVv/NQ3J/TFohTzYVHE59uYevc8+56b/DaSHkP
	 90KigHAz/T+x0F0b/1sRUJCI4M/va8Z6KBDiHa9u+9pXcy4gwRjWc+6L7kU0jkcF/k
	 o17RubKiHnekw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 801885684B;
	Tue, 22 Dec 2026 14:43:29 +0000 (UTC)
From: Zaid Al Shareef via B4 Relay <devnull+zillowez.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:43:16 +0300
Subject: [PATCH 2/2] x86/boot/KASLR: Keep the kernel below 4 GiB on 32-bit
 EFI firmware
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
Message-Id: <20261222-x86-efi-mixed-fixes-v1-2-80ec5efaa978@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2754; i=zillowez@proton.me;
 h=from:subject:message-id;
 bh=6v1fPe2PcjUwr+bDC+5fsBA5KXKXwffgGR9tSxHBvEQ=;
 b=owGbwMvMwCW2Q1y7tq7yKhvjabUkhmytnv6eQ+y/Oo8cO5duveyPwfIdIn+bPfZ4/U5QV008e
 VmvSFi+o5SFQYyLQVZMkUX+6nL3W4HSgbpl/Vowc1iZQIYwcHEKwEQyrzL8j7nYxWUlPm/JNeeP
 oksbstIP6yyNuc7897rtFpGTU2fdPsbwV+RSMaPX490ztvCIxaYzsapPu3/zdcmswy0/dI84X2L
 T4wMA
X-Developer-Key: i=zillowez@proton.me; a=openpgp;
 fpr=1FD5A747DA511B512D768F2AB8172B7D7E79D506
X-Endpoint-Received: by B4 Relay for zillowez@proton.me/default with
 auth_id=1965
X-Original-From: Zaid Al Shareef <zillowez@proton.me>
Reply-To: zillowez@proton.me
Content-Transfer-Encoding: 7bit

From: Zaid Al Shareef <zillowez@proton.me>

In EFI mixed mode, __efi64_thunk() gives the 32-bit firmware the physical
address of the kernel's return trampoline to return to, of which only the
low 32 bits fit. The kernel image therefore has to be below 4 GiB.

When the boot loader does not go through the EFI stub, the decompressor
picks the physical address, anywhere up to MAXMEM. GRUB 2.16's i386-efi
linux loader does so. With RAM above 4 GiB, the kernel may land there,
and the first call, SetVirtualAddressMap(), returns to the truncated
address:

  kernel tried to execute NX-protected page - exploit attempt? (uid: 0)
  BUG: unable to handle page fault for address: 000000000482c479
  RIP: 0008:0x482c479
  Kernel panic - not syncing: Attempted to kill the idle task!

This happens before a console is up, so the screen just stays black.

In QEMU with IA32 OVMF and 8 GiB of RAM, 5 of 9 boots crashed: the 5 that
had placed the kernel above 4 GiB, and none of the other 4. With nokaslr,
9 of 9 boots worked.

Limit the physical address to 4 GiB when the firmware is 32-bit.

The cause was found, and the patch and this changelog were written, with
the help of an AI coding assistant (Claude Opus 5.5 in Claude Code),
while debugging a distribution's 32-bit UEFI boot test.

Fixes: ed9f007ee684 ("x86/KASLR: Extend kernel image physical address randomization to addresses larger than 4G")
Cc: stable@vger.kernel.org
Signed-off-by: Zaid Al Shareef <zillowez@proton.me>
---
 arch/x86/boot/compressed/kaslr.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 29015381..ee3c0326 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -857,6 +857,19 @@ static unsigned long find_random_virt_addr(unsigned long minimum,
 	return random_addr * CONFIG_PHYSICAL_ALIGN + minimum;
 }
 
+/*
+ * Whether 32-bit EFI firmware booted the kernel. Runtime services calls then
+ * return to the kernel's physical address, which 32-bit firmware only knows
+ * the low 32 bits of, so the kernel has to stay below 4 GiB.
+ */
+static bool booted_from_efi32(void)
+{
+	char *signature = (char *)&boot_params_ptr->efi_info.efi_loader_signature;
+
+	return IS_ENABLED(CONFIG_EFI_MIXED) &&
+	       !strncmp(signature, EFI32_LOADER_SIGNATURE, 4);
+}
+
 /*
  * Since this function examines addresses much more numerically,
  * it takes the input and output pointers as 'unsigned long'.
@@ -878,6 +891,8 @@ void choose_random_location(unsigned long input,
 
 	if (IS_ENABLED(CONFIG_X86_32))
 		mem_limit = KERNEL_IMAGE_SIZE;
+	else if (booted_from_efi32())
+		mem_limit = SZ_4G;
 	else
 		mem_limit = MAXMEM;
 

-- 
2.56.1


