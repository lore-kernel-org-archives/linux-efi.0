Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=rfJ2t5kt7HbOmkcP6/xTsTeuYa11Jch5m2ApBdpiPO9NsQ5Em7REH2APMXuhusj/I9/j
	 Fk1HUtVO5BcFuOQ0uLEeQD4SlA5nYNHSktbnHZHkIWicz8Wdb7yGkuxvgS9JpmFo9TjNp
	 9MZAaL76SJWLMWbi6zPeXMGrUlDiJGOOWanki24sh2LNC8hHV1vSzqGVWiBiXS2yExKvc
	 EyXC2M+K56jGViAP8DX3JDwY9SS3LiC2y6sg+O5zbWnqzTzdQaMQFP7tIJWTv/P9zbnEz
	 VgKPJyQ9HH8k+wzF2izlhhmVPYs7JNjx5Q0RgOm3B6qAdlpjDRwe2aEKtD6EGCJBIMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=iuvXPeVkDYKRXOO7fC3zawy63Ao1kApAy/znC/vywSgDob4MhhyFPVohdKwL4Zwq7Fn8
	 px36+9QupzSm7PGyQwSDCMdCV+/G92rtQeTJ0iqW0jRrBuKifProe9YQjZOW4e0l/hiZ0
	 uOXcgcDb85vYOz+Z1pfW7YDfS261suV9sYsxl8lMvvILtjitJ6Tug5yXvWcbgThO0wbzp
	 uZjlcQBe+bXmiJy+gG5JYQPPE2vFs/AjsY5PC56BaFEljpm9eEWYFI3KmNhIADffE32fO
	 eCsWGSTiWj5LNB8SSYXp2gKq8GSVAVzy6erZG16SVO4YBQsZQFOAox1yP3+hnUz5U+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47C606A330
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A47C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55be673e029so39681cf.1
        for <linux-efi@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=RecghQqCMXHchj76dQLHG8IT9MYBd6xHs0OGOAUiGoppCSMERX6HPhNhjAzZr30Sj/
         0TJ1bOQiSpkePHvFyXm6xFWwLofzi61kMS2ENSHKYumcxek1w2fWzIQQBAV7+N72gZum
         rUMC8OywjWWIbKCw5/Js0ytHfZRjojVotKm4r6mbF4jn6Bi9HEdJ7Bh3+Qd0dxCnUBA4
         pZthW0Amq4JQ95xz4fO9IG8avwZtVLZCDRcxm4V7cBXAuz7prwtn/4iRki+kUn3KYJuP
         WUP5C7GCRLFSvSPMlQUZsitbpsT03m7KkCaxlHgutuMJxhxMei8nT0lwyTWFGgNPtC6f
         fkVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=+2QW/slStRqT2Y4dgHZ3Sq3ATqW9A/LVj+GPbbwkK8Y=;
        b=sL4EKOC6K15FP7T7xF/3n0v7u5/Fk31aniM4UargccNN1sKlW1XHJ3o+OfzPpKb9Jc
         1MLhEzfFjOycOHxX9J6YPls3o0VtUzBXLJ9ScQyU8C1hclRgSzEZDgxrSEX2Y+1Pu1+m
         pmK4ctDsgT7j/GPX4wgqK8QG7GI3JEjkEqdwXR5on1i2WnmAVqcvCoBuliilnr6ZPMDB
         soXFuvcRLS7LdcaKP2mZdQShi8g3TaBS8Vpcx7Ry05CzTv2//1xo/0YXLgSLRRa0OvSk
         KMmq0qSLq50kvctEy7PVubgYDBTk+/Rj/K+1wZYr6A7Qmc4HMN7yrYDdmO41ExFSJYZ1
         IDoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=ZeuUlqNzoLLf5dvr7tl6Jyu2dfydA9KuTLhHQ3uk+nNlsLFSTjfh1couTOy0HGzvGF
         2rpIsJA2kdZIi8Jm62Xs8evw2kSt1pRSAqo8gABjL78iLdAe/lR2kuI+z92aJn4ZGBjm
         ZEUky4G7QTDAsbxFZPMxkJNWKpkHXoj7tC6Pb0Rah7C659AF6qfxL6/mmi3ToJ3D2+nX
         NBxxYO8hCysQuIFO54ON7HEPW9fPR6GgKxjnPykHAXrP7L87b0uQlTppSot2Redy4yPS
         929DtDwbV/IxeTGnPlWB5FeZZPaD1P2RDwbW5crLhke5E9+YOpkf9TwUpZ89AMBsHT0X
         46BA==
X-Forwarded-Encrypted: i=1; AL+hErGScRf8chkrlbrW+oB6rT3bw2mN40BelIzGVHPla9pDNnX4yM1ohOKk4DyrtepcvrNtrQ3pBVSmY2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tubNKrLTv+ZcMebbFrk7O33IY47e7QgdiW1sJuqcqSo1JzmXq
	B28s5BvPllEYPuq66Apcuw7Ljp8YgDlHhV5hlUarYS34umtuWDrohRseqk73Cyyh/Fln/hamJ9n
	1Lb5r4WDBZjp+KjfRWk6qqWmemF0dzU6DkGUG3lSO
X-Gm-Gg: AZFdTZfjJhgDHE3aJyZArIZhlnI16kWjfF5rR9PLDSOBvtGiCxknmHZEnz2Vce3rSYv
	btNEpz97PpDmrU+93RAUFTjVm7EnWKr+lToeFhWkR6xdwTnsMmRV2VYIgMv3ROOZz+MCzVbbpbj
	5P2e3w/trPm4Vv+Q/NUtBjDtG85/tQFEn/YXrTYE06xrwq9JVAPQy8VJgU9mgNzpxsVIBz8Bsv6
	9AqEjRrNpLxxKH+r+cQ9GCHaB+oDDxDJGumTyjheVgZeda3qLl0vf0dgCi34IOBXoJO/I0ZqT/L
	iV6XrL/8tqfapWyzAaq2nN1aAJVVb5Q0vwMQKeDPBorpcGnuH66QyvzUG0EoGg+LXkwvixag/FD
	0Xquli7gbRw2Fh6yQZM70mFaXy4MyM9U1fJFJZ4rZiusAkHxgq6g+tv8dD04/j9B03Hg=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
