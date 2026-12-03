Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288590;
	b=uoxwAYq59y/nzbKVCSYrHgJroF9tt4e9Th03WCxWwsuxjIFsv0/voGQz6U3+xNPhzRTB
	 KYRXQbHlHMbkQ0RHz7j0Nla9EoA77HJde78h1/C8PUESTz3e5J4815F26AGYHxoHh5jCk
	 Ekixx5rSMa53f0u4MRueNdJ16fSA0ildZ5+dpfnjlO2M4yqUCyvQK+z63p0I2iflnWHaV
	 RPGWFkC0xzw/6EFAzrJOIm2Sc6W+Z1kFt0erq5ZCKLdu8OHSbFGtTz/EGSJdPZI/t57SG
	 l4XiGBoRkvYP365o6ETYPbLKQ7Cnf+7N+jF7QYrO3V7NJXH3NubZiYcEweoGt4Wy2yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288590;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=v0rNhTTwjTErNrNj2aHvWOGKz7qVuX8KWXD3oU9lD/s=;
	b=NjdkbrE3UHwWkG4AjGoIBhsMZGh2KcLCvTe0+WIBtvTRdJgwr0fq67hbijtJBDACvMBd
	 6k7Xh7c/79wRAblVuWMjLpz39nx+ZBvLcN4gb4Jz/cC9y8eV4rSvypgFs5JOh0Y8OC221
	 NeIdUuAQLJp/+k+cWxfC9xkoG6QN0Ywh+Vxp5t7V+fDwJ8hqPjhFtQ6qn0WrpvyuV7vwU
	 o58DOuMG1jAf1v51LKqKERi1HUSR44nfNwMAfClp89MfqzMBHHbdC54AH6gUUTd8TmsXd
	 NLcrupnqDqg6BywouSwnuor1GtFVCWsutucRMjfctrMnlxbyP4DbwIX5m83jbDsdSZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HPx16B52;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010022.outbound.protection.outlook.com [52.103.13.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABFA606A33E
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABFA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HPx16B52
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r5YFl1zBZyiT6SSBXWVARgJBnZ6Uh2Kn95NFQoOnKvJBadwJNe9Fz3xwTlD10Ljzy2ymD1QvHf3TenHVuOjMTKImVqRQqXt5uDMadkD3Ri0bwZLFVvs5y85wPOuKa0TzIG1cCYBTY4ud/vrco8AZYFog1cbAMswYgmvO/f0wHk0v5Y4i8guG0Fs+0fwbndobeiAHlwCt6PpvwkJLBsDUfQ2A6BEptq+QBbvC9L1LNGlu+7Z1iIPSkaLJxqk1ii83HeF22GTXslII72cdqnI4oHqWJgba0JrMXMNC5ixdZ5Nr7LVqHMJ7brZJ3+FZK8cc7dqIS/eb77h4AN1dhe3fFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=v0rNhTTwjTErNrNj2aHvWOGKz7qVuX8KWXD3oU9lD/s=;
 b=AIjYxwYDzK+Ymumy4cUwfgIERYFjMRwzlhDe9L2+YHNZlzsKdm/YeeRRtt2WRGd6MCcgn75UzGHDW2BK5ToZwM1lggyJjBPiVlSzD+3MjQ6ghzZKA5PoQUCLJ6GKmA8bBZdJO1f2TpZEcHaSkSMgjUcig12U3TGsOXOBFoRzUbp/zhr2Xw4xFOSMlpKmDIL8yQ39jeCsHFNT/235kL9EvTG8L/K9P7fK2MdTKbbPOVja7PImxBV1e/5o/+aMRx/PmTtRKpZyawNFSIZokSAEqTuC5k/Xesb7lmKPqLBJLXLGrRpzxNiGH6hb6ZdWURxN43qMqBjSdLtrzC72A/4cSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v0rNhTTwjTErNrNj2aHvWOGKz7qVuX8KWXD3oU9lD/s=;
 b=HPx16B520TdLrych3H7RAvKeyj5Yc9IvmV+L9GDu1X6Uv6Z3Yzya2LWPyyviTRnwvYz4g0GQOn/DPlowTS/IK89kR7dX64pIPCw7BpoqZ/YuXp3KfywS9tNLzVC7r69MKcNR3+h7gI29eO2C+w+NEtdGQmztDD+56MVJWvURKrvxichICsIlsZLtBmITHv1SPCXUaDo3n3+YFaPgccj+kjFyB48Wt7IdNZPn0/ajiJlf84czjTKA7psNM5l+8H+uXh9nHwPtcSOMzeVYoe+Tj9RHbK/z7P31mi6Q0E3sjjFhJCcFSzjGpX8cmROFd3tZXfENpAzdFHxGGJizqPCkrA==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH7PR05MB9755.namprd05.prod.outlook.com (2603:10b6:510:275::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:03:07 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:03:07 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v2 3/3] dm zoned: handle labels that are not NUL-terminated
Thread-Topic: [PATCH v2 3/3] dm zoned: handle labels that are not
 NUL-terminated
Thread-Index: AQHdgwUcVPUK6fkOTkauBm2QfOucgA==
Date: Thu, 3 Dec 2026 09:03:07 +0000
Message-ID: <20261203090306.1181043-1-x-professor@outlook.com>
References: <20261203090240.1180833-1-x-professor@outlook.com>
In-Reply-To: <20261203090240.1180833-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH7PR05MB9755:EE_
x-ms-office365-filtering-correlation-id: 06785589-df60-402d-7ab0-08df511c3f53
x-ms-exchange-slblob-mailprops:
 dx7TrgQSB6cUe9t9Fs5HiQGsDL5YS4QsLifjTgZD7TMkGyN9Plme8+EIJearHWKX2kQG325WK8CgKzJEUCbczcgAT0rXnCT2z0sHrfc2kBVigMETy4wDQGRRb/zErv0+T09MuhAnPc3Sng/So4yO7UrkNSpvIh6y8TIE0lNmy7jWlrcMg9VhoyJ6KvDsNvh2/I0iPyN9zhwRLe8rvM4LZKUhTQhA5TtHz3mn25neWLRM/9cJIabI/lr8gFp1mxtEAyJMzbW0WQqbOkt1vXlxBVDku3qHfU+sp1lBNuVOekJVyJkJdZGIuZ4fJpfTti3d3C3dmZxYyTf2Bn824lZQfaput+ZKJHdFC7ligsjxbGQYofN6FiQni5hNYwjw3DQpR71yXdni8UzTXVbjMzYqUkn5xcyG/djRGPt91IV2DgJA8kF1UrkUiHc9v6lkMzQC5YxwVis6UCmL+NVg3a9VI1Wwdbxw1xaVJbIERz/J+yHE7cF20DmW/Vj7qPnOlNwlUPWIuLwuqLFC5Xv2bA0q8IMWnr83xELTSra1AYpACkdrrcHZfDgVvSO7frU+oftCnYeSSfH+u3mDcl2R6zOz2FTag0DQteaeMpgaEFGM5CXc02TKygdqGHhZ8Idol/Ky0G7Xj5Qz3U9/iV7G3UgToveLcd8pj6rI2CLKyzJggSfXhgarisjcSEjrEIAMuWE5EURxorZhr5pfGPwaNm2XHIInpUzJCnj91cDeAxwk2zxOyuIT0RJhN+8Reey1KSaPgSDKlTbThZc=
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|8062599012|8060799015|38102599003|4140399003|51005399006|41001999006|25010399006|22091999003|19110799012|15080799012|12121999013|31061999003|24021099003|16051099003|3412199025|440099028|102099032|12091999003|26121999007|40105399003|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?KOhkQynMfD7hYEIHMSLVvfGgpmzg7qfeuFoFl7UvDao3gRJQ8D+kAr2E0j?=
 =?iso-8859-1?Q?WSZwblQDhDI02qhW7sC/rF3M01ankB8X3AuF/kYPk1kVnIrW2FBp2nm58u?=
 =?iso-8859-1?Q?xo86QVEamoBBGH3CGC89hUviqfFi6cCjHxFOmcF708sFNpnQ92i7LVWQ1Z?=
 =?iso-8859-1?Q?HKa5hpMSmZAb8abhKTOM7en6Bdlci24f7vLZZ6cI9+KMqt3OjTpyLcK+vn?=
 =?iso-8859-1?Q?DBRIt3+2ngk8Vtpst0ZviTlNqx/CIJ1cC1T64HA9idL7yp0Vwn5qVUJJEb?=
 =?iso-8859-1?Q?x2KgyFRAB0ot1+VicKbIRu5VryoeHOp9rLPOJJY2JLUL6a9WqlO1/BB7EB?=
 =?iso-8859-1?Q?QXJqbqixhFrMiRU8jbyCkIa6u+o+4fkpBShU53m9W3ykTEIcseVArAIVmH?=
 =?iso-8859-1?Q?nA0l9mc+YgFXz/hj0nScVo6Ck+g5VKozedGsu8bCBsRvJBx14OMsR5WeIA?=
 =?iso-8859-1?Q?nQbKBe0JRr07pHp0Z0PhywGZrrLQX0N86KjnfpfFy3pn5QvrNujTOrfRHk?=
 =?iso-8859-1?Q?tN+4kkPfYctectU7bqwDI2bBTzaZWXkcYRi9U9RWcS8GU/q5jip5C/+2xL?=
 =?iso-8859-1?Q?MlV1U+UMvLZPcu/PaVtXUeTdU6392L+x7owZmtRnEMGhyL33OU0sfOgtC6?=
 =?iso-8859-1?Q?OlQN/ffDRTI70ZjU/o8bqRbdWAZg5l5wsK4QIml1bhmMhA5SfPt/AutUxn?=
 =?iso-8859-1?Q?Z/laxtJvWnjoJmkxJjUDe90ywqMu2R9328KzH4cJTX1drEkn7/KhenqDT7?=
 =?iso-8859-1?Q?I6ohqrIBmd7cuymt1V8O0Pt/EJO6Clp4MwCjcZyQ4QMhSx+R5kUGoRPUgM?=
 =?iso-8859-1?Q?9NM23JteNbnH9q8W04kBAw8KiTwfl+G/wFTxlhZm8l4pWaJrUQpNCMAN5v?=
 =?iso-8859-1?Q?c+46xL0zweAtw+Guw9bfvnH7nRNDIBCMi2ytQqUZB7Eoaxp88cVv7LqFFn?=
 =?iso-8859-1?Q?FK08Q2pdhfsF0SvsumS1zUlPJKpYjtUVfTx8Emja2WvHNxPtEPqr4JsGC3?=
 =?iso-8859-1?Q?q7cCa2aIMdU3j50LcYSXNxxER1gnKO7t3YxZSq6oR8mACRBzOxJnifWGSI?=
 =?iso-8859-1?Q?tgVYX7oJNhTxWxgySyFdWpZ74Zh4Ek6N8xqoDjcrQkPh5twH08offJ7u0b?=
 =?iso-8859-1?Q?Wp6EgMDSkkM8w3zx2itHU8wvkAGb7clGwzp3wKh4mZfES8CKlK3JP7HjF2?=
 =?iso-8859-1?Q?pTXyZbqPlaGdFsRQcp/o28q77xCQ90pz8HEmQhBhKY0CPm1DasXeBL7C+6?=
 =?iso-8859-1?Q?3kFAQOYDsMgdszR/YdfA=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+xIX9VdKaLhEwRk8HzXuUVCfKVLNw+Y+yFCDvIMGe7eXILoihydAbpDjvq?=
 =?iso-8859-1?Q?I9PexCo0Rk3F4b9gfSPPVSsYTcoMKfqotS/WEx+SFJLavO8ClhkqtViK3b?=
 =?iso-8859-1?Q?EBp1pavlerzkskwrurQchMQIzZi/65/8g+g5SAxK6KblC0Q7gHnwCj/gIx?=
 =?iso-8859-1?Q?pLMInjMdk4BpDNrYRsdA05NaWms05DM+Rhe0Fg089Nn/cI8z8rdWIDTIaI?=
 =?iso-8859-1?Q?/Lu5xOM4J+pMQuGTgjgFfmXd++wy8y4dyfuN1okES9dpxtr+H4Gia8UlOb?=
 =?iso-8859-1?Q?Y29XnLs0M7kinRE+Uv5u4uCNo6bqOUefH634N4QnShZ3pWlsB3mtjdONcF?=
 =?iso-8859-1?Q?9NzrTC5s9DMVAShdvPV7W0Z6cvJRFGLRsmj7tP0khyc+KiOaB6LPbulCc5?=
 =?iso-8859-1?Q?4swLYkhSSrFPgiJiWiM3CbrIfzd09xxvLh7yI8ZIVMt/TctEr1cGjzNYIA?=
 =?iso-8859-1?Q?1Kc4/Bc0brKGRyyXSLxpzoXSYL6o1ee4FCIERpzCYyn0xmvWVbk3qjMEDJ?=
 =?iso-8859-1?Q?WGa1qNDpcnNSQVGxXO/SFk912DXRllyTZZQAPMM2ZS+VizMs1neyb6W/+6?=
 =?iso-8859-1?Q?GbOy2PBp/MLdUn4v2KDAhDJVQkOy0nHE2k0jGdqamu0aQMcV0tzfkMDBjP?=
 =?iso-8859-1?Q?0gMJlQnx3mmz6Ez+zLkfEplaCs9Z5DEW8YGofqg8v2/v1UlyKz8+E8ibRt?=
 =?iso-8859-1?Q?ZnoW0i8pHCuYhfxA0MYZHVxKNzIysLEI735Ygth3azubGJx9YMQda8G3i3?=
 =?iso-8859-1?Q?0ypD/orbz139nFkeU5Y41c+FhMPwqvwjPe06SSLdntzPkuuCpfG4GQtb0g?=
 =?iso-8859-1?Q?tLRzrfQz8yX+EA4W2HZUeoJzBzh4BxeZ7WyoZuGn9mXRNTxUmuT+HlykM1?=
 =?iso-8859-1?Q?NqkGPNSvjUkgoRVw5Jwc9ppaqrG3nhuo4UmawEvHmweh3PgTb4+mHHbDX3?=
 =?iso-8859-1?Q?p5b3C1Sc173mCH4AAbCzvzeD0XiG3MVy3q8jcQv4+5qT9qIuufqi/X5gv8?=
 =?iso-8859-1?Q?QNKtFM1+CFGyig8vMAcXaAUUO2l4zTbgTKXKfCuYI7mYs/IZ9C/GOCpFrp?=
 =?iso-8859-1?Q?bVGopmRQu5ARLjG++i32eRye/MMUyfYLx9W+i4IH7Ijja2UPAduhHzE4xN?=
 =?iso-8859-1?Q?VqElrCZrAFoiZVJMANV+xZUl6SFs4Etrrq8G56VxT/q8vXVASDUj/Rt0vO?=
 =?iso-8859-1?Q?8ez52ptFC0cyVizd22LueWQEaozB0ZI44GY20myNrjXW0aNs2TcL6GnNGu?=
 =?iso-8859-1?Q?TS6QoqmkKDaTUJjQXmNrXsgeGm7nbzsR8eYvXsixXCBlYb+wMyubhxPhJ8?=
 =?iso-8859-1?Q?zuQSWqi54bZKFocHdT402pZPsu58780x1T1t8ZiyPLSnslvajSF7gBGW6N?=
 =?iso-8859-1?Q?444l9+7IGq/D8f/cCvf9EjLDeemynzSDVbppf4g2+S6zFFGEf7DNlllxan?=
 =?iso-8859-1?Q?zQVM4YBSUmtfcQXl?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 06785589-df60-402d-7ab0-08df511c3f53
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:03:07.2644
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9755

If the label in the superblock uses all 32 bytes, it is not=0A=
NUL-terminated.  It is copied to zmd->label, which has the same size and=0A=
is used as a string.  With CONFIG_FORTIFY_SOURCE, the next call of=0A=
dmz_check_sb() crashes:=0A=
=0A=
  strlen: detected buffer overflow: 33 byte read of buffer size 32=0A=
  kernel BUG at lib/string_helpers.c:1044!=0A=
=0A=
If the label does not match, it is also printed directly from the=0A=
superblock, which can read past the end of the block:=0A=
=0A=
  BUG: KASAN: use-after-free in string=0A=
  Read of size 1=0A=
=0A=
dmzadm 2.0.0 to 2.1.3 create such a label by default if the name of=0A=
the device has at least 28 characters.=0A=
=0A=
Add space for the terminating NUL byte to zmd->label, so that labels=0A=
of up to 32 characters are supported, and limit the length of the=0A=
label that is printed from the superblock.=0A=
=0A=
Fixes: bd5c40313a14 ("dm zoned: metadata version 2")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
v2: Fix the commit message, the code is unchanged.  Volumes with such a=0A=
label from dmzadm 2.0.0 and 2.1.3 (28-character device name, single and=0A=
two devices) now load and work; without the patch, they hit the strlen()=0A=
BUG above with CONFIG_FORTIFY_SOURCE.=0A=
=0A=
 drivers/md/dm-zoned-metadata.c | 4 ++--=0A=
 1 file changed, 2 insertions(+), 2 deletions(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index 64e0edaa0044..04ae8e2b3627 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -145,7 +145,7 @@ struct dmz_metadata {=0A=
 	unsigned int		nr_devs;=0A=
 =0A=
 	char			devname[BDEVNAME_SIZE];=0A=
-	char			label[BDEVNAME_SIZE];=0A=
+	char			label[BDEVNAME_SIZE + 1];=0A=
 	uuid_t			uuid;=0A=
 =0A=
 	sector_t		zone_bitmap_size;=0A=
@@ -1026,7 +1026,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, str=
uct dmz_sb *dsb,=0A=
 		}=0A=
 		if (strlen(zmd->label) &&=0A=
 		    memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {=0A=
-			dmz_dev_err(dev, "mismatching DM-Zoned label, is %s expected %s",=0A=
+			dmz_dev_err(dev, "mismatching DM-Zoned label, is %.32s expected %s",=0A=
 				    sb->dmz_label, zmd->label);=0A=
 			return -ENXIO;=0A=
 		}=0A=
-- =0A=
2.43.0=0A=
=0A=
