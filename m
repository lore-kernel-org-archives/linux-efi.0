Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924694;
	b=je19AbC/EWRkTdHmKgAEz1p3x4S5B0Pa4CKhTYUgGEKEXsBv1Kuh5kP7t2XrvM9fKCPV
	 4Eio089MeaCA8JP+ICk7MaBMlBrsfAK0di/8alrEDLXXDMhx/XyDXGyXh+ARb2V2tm0sJ
	 hZZ4QtELQIIpbEmDTdyVtr5lM39utGWgghoFrRFTFb6UXRmo5RqUYD1oyXvsoiEVbJbPb
	 Y3NrTkpsz8KqrvD3LcaZJueJ9PkXIeah8lFH0mljz0MIWv3qXBKQ15htH5UVqych8HvVn
	 yQzHpN72o0XrbwRlLgdHcSwry/Z9LN7qcc+PPMZOQS23VHKTlpIqhTfL/SmRYuY7mLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924694;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
	b=D7AqpH9Up/5lKBNQ2qiHAZXskRSfdRmsfGO4RUE0jFOM0NQtBGgRlxVvladjRwBmzvnK
	 Hvrx6cbfHsa2QJM1xAGLEmy26dvf4c5D3TrKdtm/kSNz1bMcJq5A0CqzJy1MenX1p0kk7
	 Ldit4hv0Iw6XFHvHriDjnGGdtQWpYFbgUrNUo2To3aNj3n2dBxmwjdQvvdKjq+S2KFmPY
	 cFF/WFZ2zSm+xfkIo8klkFE/LXM2mYaNprsl4qBbfaHlD3sDeC8ZlCJCW/kGG/zEL75SL
	 zZDGExl+9/XbUBqD2ECy80etKVHYQ1wf0neePHW4nyLXUfP/e6pbRpPElBY8/MYukzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Db9zgLWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6C3606A31A;
	Thu, 10 Dec 2026 17:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Db9zgLWj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ReTM9rqRCGnXLjk7Xu6B2B5qL0HgluW3n3HiiXxoc27iBaCwoR8jdGh/TdFvN+Hh6e+bkFcz3JjOHloQhrempf2qSpq9Yx28XU3mNdEOgY7DD+7qWGNwpCFZlNusoppWt3HLtS1FamOlhVo67RTxOBm/lVIZAyEUzsLk0j/qw+3JEkpjIdal9X5dnMMaWyuw+gq5Zg9snrxvNLy6K0TL3Fql+KghYseXL5v4SIQ0Hkh7pp0g/jwv4cHsgM8Q4L+GH+fx6w1wtruuK0h9uEanW4Y8vmqfUcw1ugXRj2PkxV9HM5vz/odcnpqkY7q3yxiiddIhDv0jsshbIM4G+ayr4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
 b=rg1mUOau5oXWXV6VIBRioUxl4nyXknJoaz6m44sQOJjG/UBonQxtMFCH5jTVZ6fbWC2CZJ55e6P0dHOZDeEpYMDh6cXlUpusekDG+Y0IKf8f/GRW8x3YO2b3l25RsMkW5MoSRaUZ8QIhIUQgy/CjlMYzAqmk8CmtFDCCTHOchU6m/+G0MvIOV+FT9o9Bdjcr/83/mp7g/fZ5iBbJi3K6BBsS5K4ngdoaFzUlLqD+OnqRn5EMJOW0R6PMlDIcRqNBI5AEpnnfBVU8F467GeavM1Ht3uzRP3qJ5BC3ubl03BCDxhZTf8fPIpjg0Jc0XuaRcuCZFdIkKA/3salYyq1+Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
 b=Db9zgLWjOKeQ2IbqMgIJcULBJ5WFOupiCMPcDu3DIEHSKJ160vkVCHleJ6wCzmsPGcwl+3vBNi1eaZQ4YSG/NDg0YAG1WgfhuHwG1Syv6Uu07vI4pfu7Nq5REa0U50QB574ukk8CvqsHeZvM3AxnCgAFjOz8s9FgX4y0YJvzkYM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by PH0PR12MB8776.namprd12.prod.outlook.com
 (2603:10b6:510:26f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 17:44:48 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:44:48 +0000
Message-ID: <f4a344f7-417b-424d-9d14-55e34f1d6b33@amd.com>
Date: Thu, 10 Dec 2026 18:44:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Marco Elver <elver@google.com>,
 "H . Peter Anvin" <hpa@zytor.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Dave Hansen <dave.hansen@intel.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
 <axbjJir3exX238tK@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axbjJir3exX238tK@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0343.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::12) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|PH0PR12MB8776:EE_
X-MS-Office365-Filtering-Correlation-Id: e7e164e5-50b0-4468-8468-08df56e5493f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261026121527099003|11063799006|4143699003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	JMvzMbiLL7kSfztzlO5GqYagOKmHlbhliWUrxttsseSDuNY13rWRTtk0eoenmLdcfAvWj4RayqM73IkhHRPDlxJaWyyXTdKGp4zW6879o4Od9CA4cs5RXVDZKtULDkVfaWz5hmEYkDrD/OhBRnuiHXbVA9f+F0IF4jJ6zLlB+KVpo1TkfVchd6/OhPD9pq8Teno/TfUXfJ0lSQ9Axm0YRhFhsqUvaFHE4/7WrzZ3RMwahSugF2IgQOnQGnS6F96/PfxJ2yoOVyKJgQhfJ3ykbQY2MnCnhj2sCo6Zll4CFiZB+1HwVBUgO8DndQi85p4nsRcZzVRV/qDLgzBwyjfAL1dVKDU7Eqq+8qN89YQ6ltM5gsGtI/E6bbgclHfnhE7OptqiXo1lQoU6E0zmrVTQ7c6e3kigSFxIOs1czDeRlRxvbCbFrfHQuOpXQ8MkY5SYJecGqDrOqzhL8RJEaNfA+7a9Lb2EZ/zHv5l8VBc4y2XVWWoeAjNj0vLX/sP+2pxVl+1n0eQoXJWIaIEwfsFssYNmirEMC2iyhoo0AqqRRMUsGM3531xvRP5UqKxQHKhpHoQMHl72tzpyT3cAuRdxMSyqd6rWUdbz6IzPU5uzTgs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkdHRkVaNWd1YnRyR1orczdJa1R6bkJtQS9iNkl1ejNYc3A5MzNQbjZLN3hs?=
 =?utf-8?B?dm1rdmJtZlNBMkowYWZvTkhtbXlDYTFnUmtLcXVydmFXSkYyYXlnbFJLL1dH?=
 =?utf-8?B?T0daN0dGQUR5OFBycDFOT0Z1ZTZyR2hJdENzTW5sZytOSHAvRCsvQ21lZ1Z3?=
 =?utf-8?B?ZHl4TWcxNSsyZFZqRmtJVnVCRjhaa296ZzdKTTNtcUVOSlFwNzFGRGY0L0ZJ?=
 =?utf-8?B?NlAvRWpJQUxlYXc5dG9PMS9BSk4rbWFiYmVjaDA5RVpmUDQyZlM0TmVPTUtW?=
 =?utf-8?B?S0xNaXN5YzcrWnIvbEczb2FVWElvVDhlQ3hITG5DN0xuQkJxdWE2NzBmQ20r?=
 =?utf-8?B?MjdRZDF6R1U1U1owdkZRUTd1T0FwbTJXaXhjT1FPTkdoQ0J5UXB6bXpRK1hV?=
 =?utf-8?B?RXdZQ2ZET2I2QW1ObCtVbThJNnpGaWh0aS9ZNE1uN0lGcWsvZFVYdVJ4ZWsy?=
 =?utf-8?B?R04yNG1rMGxSenJuTlhHZVNrM3pWcUJ0Z0dRZ2F3bmFsMnpIQk10cm56QXRZ?=
 =?utf-8?B?cnNOT01WUE9QcFM2ditjT2c5eFhqYUJnaXRzQVVVcWIvS1lvOVFXTHg3YTF0?=
 =?utf-8?B?bmU1b3cwQ0tNRXB6VUFiQXZRa0FZWitUMlhvbUNDejFJbE5sV0FvOTN3WVVh?=
 =?utf-8?B?eXF3clRiZHNCYmZrN0RJVWNjYjdDdnhWbldsYjFMY1VnTVNnV0ZKUjdCK3Vo?=
 =?utf-8?B?ZkpsMXpES2ZZMllITlFKU0RXRHdoT3B0eUhzWTNUNTJrcE1yWkJGbE1sS3Qx?=
 =?utf-8?B?dUthblFwUEsyc20zTERnZS9hS2FYU0xhdHg2TERNRUJ2b0pFNzlOdGUyajhQ?=
 =?utf-8?B?SmFQZzdYRUt3Um9ibml1S2MxZC9IcmJ6SFhkVTBGYWtaS0RYeW5FNUlXaTYr?=
 =?utf-8?B?V0I2bkZERlU1M0p4T09tVkpYSWtwUUwwczc3ODRPVnBuQ2tySFRpMHRmL25M?=
 =?utf-8?B?dmlrd2dKOHVhaEREdUh3cjVlZ1dsQ21LdmZUYmZldWJ5Zi93Zm9QdklWa0d6?=
 =?utf-8?B?M0V3WkhHcE1SYW1YU3RWa1l1Y2hXanJ3NHl6WWZ6ZzJtUEpOSEJiZ21KTUFZ?=
 =?utf-8?B?RzViOXp0amhVOU5UcVU3NlZKNmVMUU14SDd1RlcyU1lEQ1YwZXJjQzhKWTlw?=
 =?utf-8?B?dit5bHpydUVQaGtjVzNVMEEwQlkxSnVBYU1GUzhOdHBSRzhGTHVnNXhHV3dx?=
 =?utf-8?B?MlR0NjliMk45cjU4SE5IZkd2eUxhakk5bm4zV3pEZyswakp0VFZmZlpxWHRi?=
 =?utf-8?B?L3lVNTVxUWhXRE9SUzlGMm9QcVhKbjZld0Z5OEtnL21BY0lFekIvZTR6TXJY?=
 =?utf-8?B?cHRpWTRpK2JnemU3dW1vaFBZUFUvUDR3VTJVay9OZFQ5R1JRb2tYTnN1dEtL?=
 =?utf-8?B?aWV5ZHVtTGh4TlFEOVhtNkFSNGt4ZzZ2Vk8vbDRnNE0weWtycGxobFQ4Zzdu?=
 =?utf-8?B?Z3hOb1pvSnUzQkhpOHdHZjNCMGd1ZUlFQm5YQ2RRSGpBeTh5RmFYMHhnc3BC?=
 =?utf-8?B?aTI4RmNMWXZQNmNSYjdYc0JXbVVFcm9rRHpZUUhLcktFdy9IRDUyN2VqQis2?=
 =?utf-8?B?NUZOZGU0cndKUkI0L1R1dllsQU55MGR5VGk1SFgveVJmNFhKNkovN3ZmTVVy?=
 =?utf-8?B?bU8rblNtZUhaR2M1aHk0Umk5MU54aHlzSzJlcmxTbjNqZmovaUtYd0lhdWxj?=
 =?utf-8?B?QkluRlBBcThPQVFMN2VERmh4SVl1dks0RWpYajZwSFc2U1J1NUlCbS9JNm5p?=
 =?utf-8?B?TFptK0xaS2xyQnZPTjc3cmw5VTdwQXZZZ1c5aE1zQytwYlExTjR6dkQ4OERJ?=
 =?utf-8?B?eWdWY0sraHh0YWtUUDBFQWxVUkhlT3RCcXp5Vk1nZ1FZdnNtUFlOdVEyclcx?=
 =?utf-8?B?SHhJU2liNllseVBNSmhZemxYN0VKYkJla2ZBVElYWVJlVkMwdmQzamFqdDhR?=
 =?utf-8?B?eE50OEVvOFhISFpDeE5TN2UzaFc4Q09UTEFKQ2t0NlN2K2JBVDF2dmh0a0R4?=
 =?utf-8?B?WlJpMzRldTU2bGpEa0xnVTZvLzc5T0VBY2pvbFFTNlM2ZVJQTytaMytoZFZQ?=
 =?utf-8?B?eGVYaFBZSFNVRU5vL2Y3dmd3d3FlZEkwaXJJWnlMeW9jVHFQdW52eXBnVys0?=
 =?utf-8?B?T2VhMno2czFjSVB1OXlTRnU4YUt5WVZId3pPalJFYTFiRi9TZ1ZnMXd0TXJ1?=
 =?utf-8?B?NzJ1S1BmR2JPOFNFei9XdU9tNWxBWHI0QVBjMG1BcldqV3dEUW1rUWgvdFBJ?=
 =?utf-8?B?YjZhNHA5OGFITm5kenQyNkpLRnlHSXVBV3kvQzNTVE1DaUhBLy9OdmlXSTYy?=
 =?utf-8?Q?USlDmsQ4cxoUcS6ERS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7e164e5-50b0-4468-8468-08df56e5493f
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:44:48.7975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9FlzpKE05RzfOlwvTClD1bWlGfDqZGJgzMwN8Y2Urq1uns+15ETWqt/zH/ZPU3feiF2+F6QuKsy7zFuAnpA/3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8776

>> In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
>> memory bitmap before the command line is parsed. memmap= and mem= edit
>> the E820 table only afterwards, so the two no longer match.
>>
>> accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
>> touch a memmap= hole, which is not mapped, and crashes the guest early
>> in boot. TDX accepts by physical address and does not fault.
>>
>> Making the bitmap follow these options is not feasible in the current
>> design, as a unit cannot be half accepted. So document that these
>> options can and will break things.
> I'd make the changelog more general and bring coco guest as an example.
Done in v4.
>   
>> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
>> Suggested-by: Dave Hansen <dave.hansen@intel.com>
>> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
>> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> Other than that:
>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Thanks!

Pankaj

