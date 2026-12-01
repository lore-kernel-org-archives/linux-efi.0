Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090023;
	b=WqSHD1bmSEC4v7aREA+COHc1Vlu7TsfPV2PM8HUgG1cjwJ0Dgx/J7zYf/4UafPtKsdBM
	 UPr/OTuo4F7yo3ojUwshFzqFQAzYvnEclkHqJEgDIVDk+QWDmpaG+UX2vTg5TGmZVgWky
	 YUlG9LTmoje+Xo3KBHgRHqlYnXpmW0Hqp1d1tvVn0LsmFqJecf7Jchd30k6o9KxkUHg8G
	 p40SVh33sX7M8Sqvuwjq2DOfv3WJWBOXIJS9VcvjdG67/jzX/FcEY5/A7avvbvOkSV7tw
	 11Pza9cd5kz/u2pMuCqXrNpgN91RLA4oqIbXdsUSJFDo1MTn/r0M3kWNgc92pyRiT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
	b=dgZShkPzUogzBo795d9hvk+5ndGwkKroOwrP6gpLlwXFCIZqu2ixddEksKXbSWONdnh6
	 smWlw0yeJQ8lFlWWq8WZIdgk3mU86WauWJNoZkJhx0cvnP1irZ9XUieoInQCJWaidQ6U4
	 YKzVTabnkicunl1UCEKOd0LM1L0BesklcIScmlpgMZjFZNTskfD7bjoXj3dZ/XGGJEGpF
	 Y2qAMz9UJxH46snuy0o4Z9kt6ZDc0jCWhMhYiFHk4FG7zQvAENMbgMhhPyxCHqfX2V+Dt
	 Wh8lE04G5/noWv0xU4MvlsgUX8CTSpnC6JSbFeRsEXvOFpyk8jNTljomD5qneNRKIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlB3n2ns;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8D9606A325
	for <linux-efi@vger.kernel.org>; Tue,  1 Dec 2026 01:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlB3n2ns
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so76977985e9.2
        for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 17:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090021; x=1796694821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=YlB3n2nswG/vX/Biyeq9ejFE1SEsN+ze9+18pQtJrZOi6n8A4c84+6kL5/GL9WyDL2
         Qza/hHNOEx8g+gezweCcvCr9vbwzn/Y/hz3pbM5um39kh6PiI6NkzBfuCeFzH32ZnIkG
         QJ1aYa77jJsdbtpr9AVrSaXziyhnhSMeya5YuJD0AaEBibvi2FQSE/4OCGIKRhmxzbod
         qUtoD1CGVUtBF5yfBZRZsM6azJv6+qQTiBzvrFnkk6geibaSgEaoSClTMFebMUmjmf51
         cB4FgfHnHxMmGszFkei0xWdW57/DAJx8ZeYb31jQFWFQjfvRMfBwUreDKXOywzvBJLcz
         b+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090021; x=1796694821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=h5/XLcLFurfQuUgcHjgJtSEw75WeNtuiM9GXSam6q9moh7VtbQ7CHEePofPMgf72CU
         YWxhBr6+94e7983WxVNVlY3IiSthUhnj1InmCyt0F8OWo0PbDib7q461UfjGEWvO/Dvs
         DepLuQc83BZxST/oK//sxUIKzr8mm1rCSblJxITKjvAN6Yg26tnnTa6/sAf12ry5Ram0
         ylLxpTeMo6GlUQOkkyFPTf/9s50izoMPkTsme1txqmQEIwBOENeU7zVfpvV3EwTQCy5/
         B4UTlW5cq8ltt/BodUvL0aXaFpKRAfKjTCuv9aSrm6nZ8+i6Wzdw8iLVxcoML3VkCRNa
         VNrQ==
X-Forwarded-Encrypted: i=1; AL+hErFVo5Z0jJU9NssioAnI4d8xYXUpDmo6I90Huph7DHwf3ofC37f3wPnk9vwZDsideARylU6Ph+5YHiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r7OIrThBxNEG5CmahOpXAU3H2ZH88vcnciABZmryGiel9GDdT
	x/T3wp+pw7VtEA/dmuAtM6HZ4qx1ZLuhxftUgr6UrfXy7LosFYtlq6SV
X-Gm-Gg: AZFdTZd0PUhZI8qLymnmouJhnA/wU7R+JMTUUvZ94m3nl5zm4RNbAkbBzjtva3M1zLo
	TuWqvbKV0RiWwclk+97SR83xL+1G+yOl70QSuydGmT9J7tvoDlk3daInawBbXVfRsL+QIpiouzR
	22HLqBt/t+0f4PFYkQaS0dtMm4BIersJ4s84RlIALoKSTQlXIJ0TeFPoUxG4iMw4Qj3JfP2vfHB
	TT7BJCqsKtD5pe2LAg6qkwD+2mhjP7iV3ZKMHf5Z4C2diP43oXkXcX2/4sL2/guQYONjFA/PDVo
	cadowKL1AHn76HTtHBuTzn3YHngCiFbgcnGYFQ4x8YwfwMc9aLJYx9aPqHC3y+DfbwtT5YGRQq4
	CCcKgDEFQj//m3tEfR8hZJioLBFzoGHAkUeNecq9cm/8TQ+BrghNvLaQqCpWW+m4uYkifPN88qG
	zx0wIKrwPeWB0934RmT2UguaOvoyFyfTfxYMD9gaixraH2oucRNuhNwo5ISXTJwom9ioczbnND0
	fQvyNwuTfXFj1QF10FEqSF3M3fcD4PeaNR9EPqiHods/wciRiCZPYgU6HFdb9Fom14/dU2Oqbzb
	JPpLzK+vu4KCKYRvQSVcaCRy548SX2Z7Heon9tM=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bb8881eea5mr697423585e9.27.1796090021418;
        Mon, 30 Nov 2026 17:53:41 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:40 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-efi@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 33/43] arm64: Determine THREAD_SIZE at boot time
Date: Tue,  1 Dec 2026 01:52:05 +0000
Message-ID: <20261201015240.1017259-34-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ryan Roberts <ryan.roberts@arm.com>

With vmapped stacks THREAD_SIZE depends on PAGE_SIZE, because stacks are
allocated at page granularity, so the decision cannot be made until the
page size has been selected at boot.

Define THREAD_SHIFT in terms of the runtime PAGE_SHIFT, and add
THREAD_SHIFT_MIN/MAX, THREAD_SIZE_MIN/MAX and THREAD_ALIGN_MAX for code
that needs constants. Also add per page size THREAD_SHIFT_4K/16K/64K for
assembly. The linker script and EFI_KIMG_ALIGN use THREAD_ALIGN_MAX,
IRQ_STACK_SIZE uses THREAD_SIZE_MIN and the EFI runtime stack assertion
checks THREAD_SIZE_MIN.

entry.S needs THREAD_SHIFT as an immediate to check for stack overflow
before any register has been clobbered. With
CONFIG_ARM64_BOOT_TIME_PAGE_SIZE it uses one alternative per page size,
all of which are NOPs until alternatives are patched, so overflow
checking is skipped until the boot CPU has been patched. head.S obtains
the stack size with the new get_task_size macro.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e8bcfb01d50df36bc8cb0083dae7633fd208b5cd)
---
 arch/arm64/include/asm/assembler.h |  5 ++++
 arch/arm64/include/asm/efi.h       |  2 +-
 arch/arm64/include/asm/memory.h    | 40 ++++++++++++++++++++++++------
 arch/arm64/kernel/efi.c            |  2 +-
 arch/arm64/kernel/entry.S          | 14 ++++++++++-
 arch/arm64/kernel/head.S           |  3 ++-
 arch/arm64/kernel/vmlinux.lds.S    |  4 +--
 arch/arm64/kvm/hyp/nvhe/hyp.lds.S  |  2 +-
 8 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index e55c4094a2a5..eac670152123 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -902,4 +902,9 @@ alternative_cb_end
 	get_tg0 \val
 	value_for_page_size \val, \val, (~(SZ_4K-1)), (~(SZ_16K-1)), (~(SZ_64K-1))
 	.endm
+
+	.macro	get_task_size, val
+	get_tg0 \val
+	value_for_page_size \val, \val, (1 << THREAD_SHIFT_4K), (1 << THREAD_SHIFT_16K), (1 << THREAD_SHIFT_64K)
+	.endm
 #endif	/* __ASM_ASSEMBLER_H */
diff --git a/arch/arm64/include/asm/efi.h b/arch/arm64/include/asm/efi.h
index e8a9783235cb..3ac0d8fb0677 100644
--- a/arch/arm64/include/asm/efi.h
+++ b/arch/arm64/include/asm/efi.h
@@ -68,7 +68,7 @@ void arch_efi_call_virt_teardown(void);
  * kernel need greater alignment than we require the segments to be padded to.
  */
 #define EFI_KIMG_ALIGN	\
-	(SEGMENT_ALIGN > THREAD_ALIGN ? SEGMENT_ALIGN : THREAD_ALIGN)
+	(SEGMENT_ALIGN > THREAD_ALIGN_MAX ? SEGMENT_ALIGN : THREAD_ALIGN_MAX)
 
 /*
  * On arm64, we have to ensure that the initrd ends up in the linear region,
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index 05a8efc6810d..716f346bd618 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -112,23 +112,46 @@
 
 #define DIRECT_MAP_PHYSMEM_END	__pa(PAGE_END - 1)
 
-#define MIN_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
+#define IDEAL_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
 
 /*
  * VMAP'd stacks are allocated at page granularity, so we must ensure that such
  * stacks are a multiple of page size.
  */
-#if (MIN_THREAD_SHIFT < PAGE_SHIFT)
-#define THREAD_SHIFT		PAGE_SHIFT
+#define THREAD_SHIFT							\
+	(IDEAL_THREAD_SHIFT < PAGE_SHIFT ? PAGE_SHIFT : IDEAL_THREAD_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MIN)
+#define THREAD_SHIFT_MIN	PAGE_SHIFT_MIN
 #else
-#define THREAD_SHIFT		MIN_THREAD_SHIFT
+#define THREAD_SHIFT_MIN	IDEAL_THREAD_SHIFT
 #endif
-
-#if THREAD_SHIFT >= PAGE_SHIFT
-#define THREAD_SIZE_ORDER	(THREAD_SHIFT - PAGE_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MAX)
+#define THREAD_SHIFT_MAX	PAGE_SHIFT_MAX
+#else
+#define THREAD_SHIFT_MAX	IDEAL_THREAD_SHIFT
 #endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_4K)
+#define THREAD_SHIFT_4K		ARM64_PAGE_SHIFT_4K
+#else
+#define THREAD_SHIFT_4K		IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_16K)
+#define THREAD_SHIFT_16K	ARM64_PAGE_SHIFT_16K
+#else
+#define THREAD_SHIFT_16K	IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_64K)
+#define THREAD_SHIFT_64K	ARM64_PAGE_SHIFT_64K
+#else
+#define THREAD_SHIFT_64K	IDEAL_THREAD_SHIFT
+#endif
+
+#define THREAD_SIZE_ORDER						\
+	(PAGE_SHIFT < THREAD_SHIFT ? THREAD_SHIFT - PAGE_SHIFT : 0)
 
 #define THREAD_SIZE		(UL(1) << THREAD_SHIFT)
+#define THREAD_SIZE_MIN		(UL(1) << THREAD_SHIFT_MIN)
+#define THREAD_SIZE_MAX		(UL(1) << THREAD_SHIFT_MAX)
 
 /*
  * By aligning VMAP'd stacks to 2 * THREAD_SIZE, we can detect overflow by
@@ -136,8 +159,9 @@
  * assembly.
  */
 #define THREAD_ALIGN		(2 * THREAD_SIZE)
+#define THREAD_ALIGN_MAX	(2 * THREAD_SIZE_MAX)
 
-#define IRQ_STACK_SIZE		THREAD_SIZE
+#define IRQ_STACK_SIZE		THREAD_SIZE_MIN
 
 #define OVERFLOW_STACK_SIZE	SZ_4K
 
diff --git a/arch/arm64/kernel/efi.c b/arch/arm64/kernel/efi.c
index 6f34aef3d04e..70967fe828ef 100644
--- a/arch/arm64/kernel/efi.c
+++ b/arch/arm64/kernel/efi.c
@@ -246,7 +246,7 @@ bool efi_runtime_fixup_exception(struct pt_regs *regs, const char *msg)
 }
 
 /* EFI requires 8 KiB of stack space for runtime services */
-static_assert(THREAD_SIZE >= SZ_8K);
+static_assert(THREAD_SIZE_MIN >= SZ_8K);
 
 static int __init arm64_efi_rt_init(void)
 {
diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 6c03468ae0dd..4f13e48cb497 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -62,7 +62,19 @@
 	 */
 	add	sp, sp, x0			// sp' = sp + x0
 	sub	x0, sp, x0			// x0' = sp' - x0 = (sp + x0) - x0 = sp
-	tbnz	x0, #THREAD_SHIFT, 0f
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+alternative_if ARM64_USE_PAGE_SIZE_4K
+	tbnz	x0, #THREAD_SHIFT_4K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_16K
+	tbnz	x0, #THREAD_SHIFT_16K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_64K
+	tbnz	x0, #THREAD_SHIFT_64K, 0f
+alternative_else_nop_endif
+#else
+	tbnz	x0, #THREAD_SHIFT_MAX, 0f	// THREAD_SHIFT in asm
+#endif
 	sub	x0, sp, x0			// x0'' = sp' - x0' = (sp + x0) - sp = x0
 	sub	sp, sp, x0			// sp'' = sp' - x0 = (sp + x0) - x0 = sp
 	b	el\el\ht\()_\regsize\()_\label
diff --git a/arch/arm64/kernel/head.S b/arch/arm64/kernel/head.S
index 3641e638b31e..6bccecb1be91 100644
--- a/arch/arm64/kernel/head.S
+++ b/arch/arm64/kernel/head.S
@@ -198,7 +198,8 @@ SYM_CODE_END(preserve_boot_args)
 	msr	sp_el0, \tsk
 
 	ldr	\tmp1, [\tsk, #TSK_STACK]
-	add	sp, \tmp1, #THREAD_SIZE
+	get_task_size \tmp2
+	add	sp, \tmp1, \tmp2
 	sub	sp, sp, #PT_REGS_SIZE
 
 	stp	xzr, xzr, [sp, #S_STACKFRAME]
diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index 31e398bdc983..89a60e07dc52 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -81,11 +81,11 @@
 #define RO_EXCEPTION_TABLE_ALIGN	4
 #define RUNTIME_DISCARD_EXIT
 
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
 #include <asm/kernel-pgtable.h>
 #include <asm/kexec.h>
-#include <asm/memory.h>
 #include <asm/page.h>
 
 #include "image.h"
@@ -325,7 +325,7 @@ SECTIONS
 
 	_data = .;
 	_sdata = .;
-	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN)
+	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN_MAX)
 
 	HYPERVISOR_DATA_SECTION
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
index 69b8fdbc977e..fc0f543ba76d 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
@@ -7,9 +7,9 @@
  */
 
 #include <asm/hyp_image.h>
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
-#include <asm/memory.h>
 
 SECTIONS {
 	HYP_SECTION(.idmap.text)
