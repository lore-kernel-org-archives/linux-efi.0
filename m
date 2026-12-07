Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=CfGNN/59S28DDnQzzAoI5pmrn5IR0mUAjSg6d247VcW+DYj7ViZ80i8ZttLkYCLA6/MR
	 YDAriM8H2vHvZ+c434uTgBChnOSO0g4IAtNJw7oH0Q1HRt5ffcoPB6xlB8oJre9A7lbIM
	 yciPPoVct7KBkZT7Fo+J2TiB2EPDw2MGcFQZdO7cBt+Mql++O2Qm7xZUlEdRQXlIaMdli
	 M5lbesUJwapFpHkqkOCfvXznUOJrZCjVf+tL/Yo4RIYGU24heDMkMTDHbsgll+8pnr5AF
	 55C+hCzmb9g2MYrdBptFXDGAIAqSI1q7P/2zzHskiImcBzPg+9avpMqTkcDpAGzcqXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=3hsllwncAnpx3XdDYC6JkGcrsgMh+ERb9CXbiIC8hHOm74Vu9yKWNic1dAUyivUVSoKL
	 hMI1fLKH/oxmiuxWW0au1uvldb+rt8zpNtwwxbwYvzvFLX5xN0b2nRMCILNEHBIgg1jj9
	 lD7C41iDL15daW9QQ4CorDBCXXjq4G13Z1C2MpIfyUBLaHiFDhFn/SvJhdzFWt9twGzNR
	 xnmxA2kIpzXgfu71uQ8pEQETdk0STlRIlZdpQfbOvMVlpPYEXL0IiPoCbZOo+bIt5bYz+
	 81Sepai2lxgskB4mENwJhhIc6YUZSHWIkFU/xjKQlLwAjAbyHszY2Obx7GyYNb6yHUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B575606A338
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B575606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so37091cf.0
        for <linux-efi@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=hq2akTHS8N2SKgiennZkeiQyFUtUDU8QU0StXdJWds0AKM0P3MlV+88F2aaEczMvWt
         uyLWDbvP19/1u1XZtsgHyb19vslAdSescoxcidJuGGU9MQYJeDNSCeZaToBB6KPd62kK
         CtFigsd+j13boR0N3Bsho30jp5Wlqcx+kH9L6JOFxnPe8lfdGAmX/ddrIMovBQ0H8Wjl
         ZFnZPpW+MaR2MMCyZSLxgodmzhsGW7X74PKcuO+0h3TLWV4i0SwirQ/DIWNR8LIfthxo
         Tyb6eBUVb47dtQT6W8tQ8Td18/O0BQOMbfnkddfUknvO+B5Op44y78D0pKmoPqrChkTL
         DiuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=gVfFtUXI5o2kYbiWNdKoxpDiQjFtM0C4XJg00weKXuM=;
        b=Q5ovxEPB8ePmbbECZArpta7Smvx6rzkfRZm4TMFcA/ca+GE/fYqfZ8OnneOnhL+Cpo
         rXnejqBaUGTR4YP7MomZRHeVjB87hHE35d1zPfP/V+niDyVShK3KDmizj7ZA7f5huViJ
         4H8oEzKsUAfQDIpJqDxcbsPUuq1WGoGouBwMUDxC8LMswVYjn3M+QwdjMbM7k7m5C7a5
         cRaCOM0emzrBonu1gerEo1BZGiU3mv9wyvBUISxHE66JOEnfT58ty3ujCqhAu0gRbzmu
         MaGGboCRMYCaxCySM+S3YF5FHiyUM9i7zi3Vl5CQgOpiL43ZR/i3MLcSLDUE2uJt3mbK
         U5gA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=mTM+Xk+AesgWpuTRI9zAaj1wQx8uc17BOd838R5r3d9zc7k/u7bkW0vvOFxck9BBLe
         KLPqFJoJby+z1xtiNkKbERi8SG+fm9G1tsKBDOr6aFB3UZzz8+Oz57EwGEUfrkhpzJFi
         lIGvYBMTq+GFZ33FKKut1w2Bor4zer/XMF86fu1YCcGLj8SyPiBXkjqX4GlIQZEmpPtz
         diXZwUy25SPvhaS1SSilBd7s79tYtX09c7hX/zCxiuO9fzzcaYH5qLX4Iyr6F6nPbyH6
         kSHrnATXonUm2qtrveeQ7TxZYH3GgdioVof9fEItDGUbuMgs3vzG19YjV4PKjH0TE8CA
         RMvg==
X-Forwarded-Encrypted: i=1; AL+hErHrAaspg/l9vBeyWGgKvNPq/qWOZitdbfL/eZ32JLZTcGRAkbdOT/xcSubKZ7ilSQGYTLUXTpMufzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p2E/RRtmFSEYTTgpT2aXL8tesVqJ7COrON/NNCL6QM/VVCkAw
	PeH2gHPvdgHfxuvOrwvvsjawBI8YQTbB+RpI/VcX7Tz9P/NYZaldAouuqQs86imh3kQD2a5XYSF
	FhIHBqM5GdBYR0Pm8OGLTbD58mELeHglOmnRwhb63
X-Gm-Gg: AZFdTZc5PEv4pcgGox2YDNOGutRp4g6otTOv/NiXQWVDxnSs3QWqR6mP/zRVye57dJY
	E+PbUDLNWmVUC2YJiJ59JqQFdVb3gdGXCKU79AuTeN+OL+XBC6YxfdQWFKEk8ip/uUhK05xjM89
	H+45laJ/aEpTWFyTXtMWOqHwF2agCUKZYRpRwp+KT7UbCoxi/COv02k77hEg4qkZLTSPx8SaK7a
	B8ZJ2PXvkUArrfTUxhn7uf3bqkpZt9a8D+x03jlJZF+c1hftbJwV4zkmOCr40fZAGhstDD8R3YB
	EUTb77R4n4P0hOA4pTmSOcwV8ZwO7SqVvqnma0dIBfXrycRJLDElQgr4TloSeM5/z1BkMQpq/RH
	DiSInyEBQMVy8t/ZE1LPHMKWx1bEpk3Ic1/sVSLXxleQe9PfII3WsyzazCP9RO4UrGOs=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
