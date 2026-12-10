Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937617;
	b=q05jwUM/arISHXIez29gRV52CNOHXNgG27huP1cCZyvhaBOWj4j+J6Nd0PtlWkSDoMzi
	 DnqvH5U5gLBes8FcepNtYweyUwq0a1+MO9R8HKUINiFHtg964Rhl6o7iUuV/ISnY3O6py
	 Xpps1s5t42iyzyjg42MJMzgJDmTnTZaaIrbBTlNz+r5p+F0xqQsrAWiy5XsoPiz9/6Tk+
	 P3OwqBbrT1iNwF7uILVNL2cxRnE6zoCwe1lVjPNVByiLwFOf21mtpJQ7OQG0oay87SJya
	 OLs9dIP0Yk4v9lTgvRSgSzW0xUwk04Ihpv4J5KhUdlAKJvIiRjm2rtHlOJwZRX5udVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937617;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qDD7vw0/qwVdlvuUk6I94m5cPmVW9SOU51CPV6n7YXk=;
	b=2w2ZSaFDn1zJhopylgjh7qNXHgFtNBsVzcPwkSOjBaO41CZ6rh2uTmSKuKmXXzAtIuAa
	 pwompxJGF11U+PMfNXhkEWBxLWsYQDpd2Oa/9nBLOmZ03riwPrv8JZvGWy/fBRGoaTlN6
	 JkmxwW86feFobLU0IDHhjMe90aHVW50d+4R/n+mMKXJ+Q25FGjrej9MNCXWaymyDO2Fv2
	 54AyjzSrhE7rluZTKQOxN7gIR3rV0LFvDEdcvw2DlGYlrn0pL8lpVLpLkISfe58Q6bpr7
	 rpM5o1pWJKWc+KMwf/e3f7OMjypvJshP73RAUvyYoNgEH7mAEcgJnBY1tanjrZJAkRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+lISNtv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41D8606A336;
	Thu, 10 Dec 2026 21:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+lISNtv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBEB1F00A04;
	Thu, 10 Dec 2026 21:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937617;
	bh=qDD7vw0/qwVdlvuUk6I94m5cPmVW9SOU51CPV6n7YXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=A+lISNtv9DAhnJvDTusv2TIV2wWs1y+m63qGk49/9y+XpOcJ1Z5Rc5bIqjLVhaapI
	 oYS0DZnlisAFQBmBfWuJBYf70rfvRoA3SNgZRUmaNtqrAsDoZnrzV7yAKP5KzVFAYv
	 rD3dsV65dNBc943vdpp8kkvClkp/G8dvX09zNJ4HIusyd8dPCGeI87b32FtfvhkUfI
	 1pe7f1qWx4Xk6+m7j/ob/gaCbgMDizpJXN9z5C6A3w5Pi0NB3DfFCA4Uc2yDBT4Sc/
	 J/ShulcjdEc1c8/n+e9Dbi7disR+X8GDoXpcMAnHRjPlGnPYA0hkjp17CjUiXkWeyQ
	 0yczBQ1JmOhNA==
Message-ID: <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>
Date: Thu, 10 Dec 2026 22:20:04 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev,
 oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>
References: <20261209214808.21440-1-mason@kernel.org>
 <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
 <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 19:45, Andrew Morton wrote:
> On Thu, 10 Dec 2026 12:54:13 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> On 12/9/26 23:00, Chris Mason wrote:
>>> Once an mm_struct has more than 2^32 references, mmdrop() frees it
>>> while it's still in use.
>>>
>>> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
>>> Files like /proc/<pid>/mem hold a reference to the mm while open:
>>>
>>>     open 2^32 such files
>>>       proc_mem_open()
>>>         mmgrab()               /* mm_count wraps back to 1 */
>>>     close one of them
>>>       mem_release()
>>>         mmdrop()               /* mm_count drops to 0 */
>>>           __mmdrop()           /* frees the mm while it's in use */
>>>
>>> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
>>
>> Yeah, requires a bit of work and quite some memory but this should be possible.
> 
> mm_count is ____cacheline_aligned_in_smp so this won't grow mm_struct.

Ack.

> 
>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> We should definitely CC stable.
> 
> How come?
> 
> It seems pretty theoretical 

Apparently with sufficient kernel memory (< 1 TiB) it's perfectly doable.

> and if someone is permitted to open that
> many files then they can blow up 32-bit counters in vfs (dget(),
> mnt_get()).

The dentry's are per file and multiple ones can target the same MM. But yeah,
maybe they need similar care? @Christian?

> 
> Unfortunately systemd went and set /proc/sys/fs/file-max to LLONG_MAX
> so there's no protection there.
> 

Yes. I think this one should go to stable. It's trivial and the other 32-bit
counters should be handled separately.

-- 
Cheers,

David
