Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=OeFM3wsvR+IKfAJlNddvJftohfZLGNEX2lMXX0E0h1aruNIkDLazGonspT1pB7F6pg3I
	 sZPx1WQoSv5bOqei+hSzlsNKnoxVNWU+swkJiuDg1KecZ8HkSEUBll56fHZELpoJc3GsY
	 UgZ7UKEym4WxSRApnMTdjBrcyKULZ5BgTlBoS3/ICZ59mQgyUYZjQQxAv5pcbkyT0t93w
	 QZsjQz+St8dgl8xRpRIrgUfOMms8c3G9lB0n5M4T83r3FGIcYH0w84tUjoVkw9coUciGW
	 9yVDJCskAhmJ3zeqb31+m/ilxBffXGV9JJlt7BBn/vDmQg0KPcCKAqKQUFGtjEqi/dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=ceM9CbliIkk73/68SYvOSztaAiH53STPh9KxKEzUbcPpgs5b81cPvWPoVAW+/6zKmWxj
	 wyOx268NB6QluHZrVZVI+yfO6toTKfCtIoeOsuvESQUe0hpo5afuAxs12CFG7zF6jjDF6
	 A1pOQm3awqEA3QLTZS98hy+SDErGis7M/u6PlSWwgqb7K0CG5pVXmVZLG/bl+ENx3ihPf
	 4Y+rjGdoyUvqccVj91A2FLK1fN2zqaR8ZxiGcLEkqPNJstBMO1uxLCtW4qU3JUwoLhYf1
	 ZphzGz9VdSjv+b3yhy9iTEGykHKeDDWOfN8NC36mUf+nN/rsfUNKkTbugI/Y2U5bhEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCC0606A338
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCC0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so34831cf.0
        for <linux-efi@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=A9miWj4L7TqHpGBHGR2VKA9UQZ1L0LVzgbvhdmnK44UvpuK4kB6Z1ToPomc9CxLv1L
         sG+zvNkN3LDlx3OTpPy66epNy6wIcethPItFARRgkJmYWBrWJxtf2flvZ8PnltCsy0KO
         2zPisuIYucyEKvxV10qswGWBRy8BQUNqCfXhY7QAdeZbSpgB5eRy4zxnfaSlWbq///X4
         42LqIYH0hAgEwrO6A6CQL/jwyZsgJ8PbptfEO4AgxNNyZFnSqW3Cqsr6xNBQTNFciPQE
         VEpk4lcUq7weIP4CX6YhCfatoVcjtPr0DlGwV4H2oIM6pgwizaO5cQ/ZV063MCxnBX+L
         FhHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=NFGTbmYAGOIT1Lww4tZj9s3cq8X+WD4D/U+xjFXIa1A=;
        b=G3V6+9FpgMWNOWshGMCXR3pLpy9FS+jdwocCpMDmpCwEbPLg1xOKWyLY9RGaVyRDrv
         k066yJvYUUV1QztcFlQzlJ1lZK7gyJdRgzsBRDXeImVELhneUuM1dC3cM8jYfTviARrY
         9B1AFYHgWxzCU8KWAThTeWUp4zwDLrG6YV/GpnHfN5HHCfpjbUSk5gZ3gMBeX41u3E6V
         s6FH1t79kHGkDJh43kuh4A5khrbhq4YW3iYjkR74qyaDgtAiaU0rzYpFRQj6pm17WBhW
         tO+gsa2nIL7sw2qJpKh/odDsNT6h5feFXC1PT/vRvYGcsjewO2iLUBJautRm3VEqYaIx
         Mv/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=eDfhP2G9GWj6FdfoaHm9o3MDB0iBlrjWSvsSGjV0boArltK7l4mrFYT5v2ICsUYucw
         hoR2yk/O5WYWK3c0S8xAMVzjOCYSCXpAhCa0Yn7WEuMiL+6HOhxOCEjLukglGJhJTNCT
         x4iRPzN7Tj2V4jei5tmE8oIzmTJEao+O7ffXS29sRXe+udYCwj3OtQSN4rh3ryI8uDtU
         EnKKRrjydshI26pQ2D7wCiZ27oFhxA8UIxzYrGCvIRENWhmot6TM1hdMPzFXib9UsMnf
         Krgazj4hlSD/ssaYwWXTvDY4CWK55PKkTkM3p9iVM7y36yyyd8GFQ1S5MOq4N4HL0edT
         tuLQ==
X-Forwarded-Encrypted: i=1; AL+hErHAAXdckrcmPakzw4tvj2xYzeZSbGA7g6/NNoGXheBJqD1qX/Z6t7k3sdKMw+fUOxLv9NF20xwLfXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S/c5OSVa8rg9x0/6LM2iF92kBPysUvDTctLPdsWMVG1xBPlq5
	9QZwSGXGDed8fzi9ayO0g9cceMwv2T+f65cmZLD9f7iFCEKKyghfqiDvQDZqFJgwOOE235q/w4A
	KVaxdcqromve1dtPrxWLXJZLthOB9Z6oa34OPTp8j
X-Gm-Gg: AZFdTZfZOD+nAwh37V5k/R4l7CCJ+R+wlmRKRNR18zJSx/fEMQmr2dXzbpV1sS8cy0U
	EK6PwiL0jomlZM/a6cOPiao6ggtnFPeYGBOxX3equumws5QiIy9qpiaqzqS0PD4Vc0I31Qqug8Z
	GMO3oHJUIsY8pieBQRC+TBozcMfqrd2jTLf3Z89iOGeFsFWiTA4Tyk8pn4+t4LVxJ0S69+K4lDC
	QwKVqQKZ3dFd0Pbl5MrCjPf7sLraKUWs5+sLvq/Cl9fYCWOtFF+lY3fAmNew4qHbNbfukeO5wtm
	ARYSARs6k3IupCmm1pLv2NiGDjU2qPVCUn987SLToWAo+pBWNUoy5xaJu70O3PZEIofhgKwQJrw
	fiyoVvcvjggY5jjtB9w/pMa8mV0S2URIUmS3IxyFZvlgn5f9frKlRwtjr8XvTh/p55wI=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
